From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add top-level/overrides.nix for package overrides
Date: Thu, 26 Apr 2018 16:26:41 +0000
Message-ID: <39515.c384704496@nixpkgs.nixlore.dev>
In-Reply-To: <39515@nixpkgs.nixlore.dev>
References: <39515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39515#issuecomment-384704496
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How so? nix-env -qa and https://nixos.org/nixos/packages.html finds the variants just fine.

It's true for package.html but for nix-env -qa only when appendToName is properly used. For instance, there are two entries for pulseaudio:

```
pulseaudio-11.1
pulseaudio-11.1
```

One is pulseaudioFull the other is just pulseaudioLight. I don't think there is a way to tell the difference without looking at the actual .drv file.

> No, the defaults should be what users expect. It would be insane to have a say, Firefox without audio support or video decoding support by default in 2018.

I'm fine with making audio and video decoding default. I just don't want any packages that depend on Firefox assuming that audio and video decoding is enabled (if they need it, they should override it themselves not rely on ```firefox-with-audo-and-video```).
