From: "sweber83" <sweber83@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add package for pkgdiff
Date: Thu, 31 Oct 2019 09:15:37 +0000
Message-ID: <72312.rc341026175@nixpkgs.nixlore.dev>
In-Reply-To: <72312.rc340961176@nixpkgs.nixlore.dev>
References: <72312@nixpkgs.nixlore.dev> <72312.rc340961176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72312#discussion_r341026175
X-GitHub-Login: sweber83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pkgdiff/default.nix b/pkgs/tools/misc/pkgdiff/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  buildInputs = [ perl ];
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  dontBuild = true;
> +
> +  makeFlags = [ "prefix=$(out)" ];
> +
> +  postInstall = ''

@jonringer 
Can you explain, why this is necessary?
My .pkdiff-wrapped already has the patched interpreter line, without calling patchShebangs explicitly:
```
╭─ simon@simon-desktop  ~                                                                                                    ✔  10194  10:10:53
╰─ head /nix/store/gahyv2fkly0m3ckdqyspfg8s01wy7xk3-pkdiff-1.7.2/bin/.pkgdiff-wrapped
#!/nix/store/5r85g4zzk0djffzs47zaimvkxfmbpp3q-perl-5.30.0/bin/perl
###########################################################################
# PkgDiff - Package Changes Analyzer 1.7.2
# A tool for visualizing changes in Linux software packages
#
# Copyright (C) 2012-2016 Andrey Ponomarenko's ABI Laboratory
#
# Written by Andrey Ponomarenko
#
# PLATFORMS
```
