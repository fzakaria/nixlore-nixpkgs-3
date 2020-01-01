From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Added micronucleus
Date: Wed, 01 Jan 2020 18:02:13 +0000
Message-ID: <76621.rc362335708@nixpkgs.nixlore.dev>
In-Reply-To: <76621.patch.8e5b810ac85f@nixpkgs.nixlore.dev>
References: <76621@nixpkgs.nixlore.dev> <76621.patch.8e5b810ac85f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76621#discussion_r362335708
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/micronucleus/default.nix b/pkgs/development/tools/misc/micronucleus/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +     sed -i 's\/usr/local/bin\'$out/bin/'\g' Makefile
> +   '';
> +
> +   installPhase = ''
> +     mkdir -p $out/bin
> +     mkdir -p $out/lib/udev
> +     cp micronucleus $out/bin
> +     cp 49-micronucleus.rules $out/lib/udev

Future work, not needed for this PR:

You might want to PR a makefile change upstream, which updates their install taget to use `DESTDIR` and installs the udev rule too.

We'd then only need to set `makeFlags = [ "DESTDIR=$(out)" ];`, and could drop the custom `installPhase` alltogether for the next release.
