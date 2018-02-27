From: "joncfoo" <joncfoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PulseAudio: Disable flat volume?
Date: Tue, 27 Feb 2018 18:06:30 +0000
Message-ID: <5632.c368971115@nixpkgs.nixlore.dev>
In-Reply-To: <5632@nixpkgs.nixlore.dev>
References: <5632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5632#issuecomment-368971115
X-GitHub-Login: joncfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `zoom-us` on nixos definitely sets system volume to 100% and blows out my eardrums with flat volumes. Skype used to do it too, but I haven't used it in a long time. I think anything making ALSA assumptions behaves poorly.

I have the same issue with `zoom-us` - it always turns up the volume to 100% when joining a call.  The experience is jarring to say the least.

@cstrahan's suggestion of adding `flat-volumes = no` to `~/.config/pulse/daemon.conf` solves this issue for me but I think this setting should be the default (just like in ArchLinux).

Alternatively add the following to `/etc/nixos/configuration.nix`:

```
  hardware.pulseaudio.daemon.config = {
    flat-volumes = "no";
  };
```

It saves :ear:s :)
