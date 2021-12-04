From: "kylesferrazza" <kylesferrazza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] SWT reproducibility
Date: Sat, 04 Dec 2021 04:34:41 +0000
Message-ID: <59999.rc762384449@nixpkgs.nixlore.dev>
In-Reply-To: <59999.rc716070451@nixpkgs.nixlore.dev>
References: <59999@nixpkgs.nixlore.dev> <59999.rc716070451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59999#discussion_r762384449
X-GitHub-Login: kylesferrazza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/java/swt/default.nix b/pkgs/development/libraries/java/swt/default.nix
> @@ -49,37 +63,84 @@ in stdenv.mkDerivation rec {
> [...]
> +  patches = [ ./awt-libs.patch ./gtk-libs.patch ];
> +
> +  prePatch = ''
> +    # clear whitespace from makefiles (since we match on EOL later)
> +    sed -i 's/ \+$//' ./*.mak
> +  '';
> +
> +  postPatch = let makefile-sed = builtins.toFile "swt-makefile.sed" (''

Do you still plan to update SWT now that this PR has been merged? @bb010g 

I'm trying to fix `ipscan`, which fails to start up, with:
```
***WARNING: GTK+ version too new (major mismatch)
***WARNING: SWT requires GTK 2.18.0
***WARNING: Detected: 2.24.33
```

And then a JVM segfault:
```
# A fatal error has been detected by the Java Runtime Environment:
#
#  SIGSEGV (0xb) at pc=0x00007fe4605448bc, pid=2188, tid=2189
#
# JRE version: OpenJDK Runtime Environment (17.0.1+12) (build 17.0.1+12-nixos)
# Java VM: OpenJDK 64-Bit Server VM (17.0.1+12-nixos, mixed mode, sharing, tiered, compressed oops, compressed class ptrs, g1 gc, linux-amd64)
# Problematic frame:
# C  [libX11.so.6+0x308bc]  XInternAtom+0x3c
```

Hoping an updated SWT will fix this...
