From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fontconfig incompatibilities
Date: Sat, 27 Sep 2014 18:16:58 +0000
Message-ID: <2050.c57061131@nixpkgs.nixlore.dev>
In-Reply-To: <2050@nixpkgs.nixlore.dev>
References: <2050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2050#issuecomment-57061131
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Proposal for merging into the @vcunat branch: https://github.com/lethalman/nixpkgs/tree/fontconfig
- It modifies `$fontconfig/etc/fonts/fonts.conf` to include `/etc/fonts/2.11/conf.d` . There's a passthru `configVersion`. The configVersion variable should be bumped every time fontconfig breaks backwards compatibility of the config.
- Uses 2.11 also for cache dirs, not sure if that's any useful.
- It removes the xml:space because new fontconfig does not like it.
- I used the `makeFontsConf` approach instead of applying patch to the fonts.conf like in @vcunat branch, since I thought hardcoding also the fontconfig cache dir was a good idea, but I'm not sure about that. 

**Nixos**

Nixos should write an `/etc/fonts/fonts.conf` with fontconfig 2.10, and write a `/etc/fonts/2.11/conf.d/fontdirs.conf` with font dirs only for 2.11 (that is, no `makeFontsConf`).

That means, applications using `makeFontsConf` can benefit of fonts specified by the user in nixos because they will be in conf.d.

**Non-nixos**

This still breaks non-nixos applications, since with fontconfig 2.11 the /etc/fonts/2.11 is non-existent.

The gui will be full of ugly squares, unless in nix.sh we explicitly set FONTCONFIG_FILE like we do for ca-certs: https://github.com/NixOS/nix/blob/master/scripts/nix-profile.sh.in , that will only work with nix 1.8.
