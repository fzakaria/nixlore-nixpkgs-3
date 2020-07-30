From: "skykanin" <skykanin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify + PulseAudio : No Sound
Date: Thu, 30 Jul 2020 22:20:02 +0000
Message-ID: <64686.c666740729@nixpkgs.nixlore.dev>
In-Reply-To: <64686@nixpkgs.nixlore.dev>
References: <64686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64686#issuecomment-666740729
X-GitHub-Login: skykanin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @alexameen can you please re-test the issue on either release-20.03 and/or master? I'm a pretty heavy spotify user and I'm using pulseaudio by default on my laptop, so I'd be happy to debug this if it still exists :)

I'm just got the same issue on my NixOS system today. Spotify stuck at 0:00 and not showing up in pavucontrol. However this issue is specific to spotify. Everything else works fine with pulseaudio. More info:
 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.10, NixOS, 20.09pre236091.28fce082c8c (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20200721_ff314f1`
 - channels(root): `"nixos-20.09pre236419.a45f68ccac4, stable-20.03.2668.7c85b915892"`
 - channels(skykanin): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

My pulseaudio setup:
```
hardware = {
  pulseaudio = {
    enable = true;
    support32Bit = true;
    package = pkgs.pulseaudioFull;
  };
};
```
