From: "JeffreyBenjaminBrown" <JeffreyBenjaminBrown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [WIP]: NixOS: (Jack / Pro) Audio Infrastructure
Date: Thu, 16 Jan 2020 04:26:45 +0000
Message-ID: <71283.c574976258@nixpkgs.nixlore.dev>
In-Reply-To: <71283@nixpkgs.nixlore.dev>
References: <71283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71283#issuecomment-574976258
X-GitHub-Login: JeffreyBenjaminBrown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> did you get jack running?

I did! Now I have a new question :)

My new setup and procedures are described in the last section of this comment, in case they are of archival interest.

# New question: How do you do routing?

I can start Qjackctl and get Supercollider to make sound. But it's still true that if I try opening Cadence it tells me "jackdbus is not available" and grays out all choices under System. (That's true whether or not Qjackctl is running.) **Side question**: That seems strange, because I thought Cadence was just a heavier alternative to Qjackctl when it came to managing JACK.

On my old Ubuntu system I used Catia for routing -- e.g. to send soundcard input 1 to the microphone track in Ardour. Catia can be launched as a standalone app or from Cadence. But now, either way I launch it, Catia says, "JACK is not available in this system, cannot use this application."

# My setup (both declarative and procedural components)

Here's a [permalink to my latest config](https://github.com/JeffreyBenjaminBrown/nixos-experiments/tree/1e8a24018ab39f8a57bc8ea5381213fb9a5dd3cb

I'm no longer using musnix. I also disabled these lines that I had copied from @magnetophon's config:

```nix
  # services.tlp.enable = false;
  # services.jack.jackd.enable = true;
```

I believe the entirety of my audio-related settings are now these:
```nix
  security.sudo.extraConfig = ''
    jeff  ALL=(ALL) NOPASSWD: ${pkgs.systemd}/bin/systemctl
    '';
  sound.enable = true;
  nixpkgs.config.packageOverrides = pkgs: rec {
    qjackctl = pkgs.stdenv.lib.overrideDerivation pkgs.qjackctl (
      oldAttrs: { configureFlags =
                    # "fix bug for remote running" (says magnetophon's config).
                    # Allows you to run multiple instances; probably unnecessary.
                    "--enable-jack-version --disable-xunique";
                }); };
```
(The qjackctl override is harmless, right?)

> Get your jackd settings (to be set in the qjackctl GUI) from elsewhere, for example the Arch Pro Audio wiki page.

@magnetophon, you meant [this page](https://wiki.archlinux.org/index.php/Professional_audio), right?

I checked `/proc/asound/card0/codec#0` and every device listed supports 44.1 kHz (each line includes the word "rates").

I'm sure there are better configurations -- for instance, I'm using way more frames per period than the Arch wiki suggests as a reasonable starting point -- and I'll work on that once I'm in a position to feel it. But anyway these settings got SuperCollider to be audible:

  * "default" or "hw:0"
  * 2 periods per buffer
  * 44.1 kHz
  * 1024 frames / period
