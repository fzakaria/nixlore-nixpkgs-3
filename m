From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: cross-fixes
Date: Thu, 29 Nov 2018 04:30:19 +0000
Message-ID: <51180.rc237349993@nixpkgs.nixlore.dev>
In-Reply-To: <51180.patch.b7893a700daf@nixpkgs.nixlore.dev>
References: <51180@nixpkgs.nixlore.dev> <51180.patch.b7893a700daf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51180#discussion_r237349993
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
> @@ -85,19 +85,15 @@ self: super:
> [...]
> -    nativeBuildInputs = attrs.nativeBuildInputs ++ [ python ];
> -  });
> -
>    libX11 = super.libX11.overrideAttrs (attrs: {
>      outputs = [ "out" "dev" "man" ];
>      configureFlags = attrs.configureFlags or []
>        ++ malloc0ReturnsNullCrossFlag;
> +    depsBuildBuild = [ buildPackages.stdenv.cc ];

Not sure about this one @Ericson2314, this is one of the cases I mentioned a while ago where the build fails because there is no `aarch64-unknown-linux-gnu-cpp` and the build calls `cc -E` wrong. 

This should probably be fixed by adding `aarch64-unknown-linux-gnu-cpp` and not by adding native `cpp`. This is also the case for `ar`.
```
$ ls /nix/store/n4lf26a3mqpnfh1m5rccj4pgxamrkjql-aarch64-unknown-linux-gnu-stage-final-gcc-debug-wrapper-7.3.0/bin/
aarch64-unknown-linux-gnu-as   aarch64-unknown-linux-gnu-cc   aarch64-unknown-linux-gnu-gcc  aarch64-unknown-linux-gnu-ld.bfd
aarch64-unknown-linux-gnu-c++  aarch64-unknown-linux-gnu-g++  aarch64-unknown-linux-gnu-ld   aarch64-unknown-linux-gnu-ld.gold
```
