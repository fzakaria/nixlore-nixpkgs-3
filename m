From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idris modules: don't remove gnome packages from scope
Date: Tue, 27 Sep 2016 07:23:00 +0000
Message-ID: <19002.rc80633285@nixpkgs.nixlore.dev>
In-Reply-To: <19002.patch.01fad9b75183@nixpkgs.nixlore.dev>
References: <19002@nixpkgs.nixlore.dev> <19002.patch.01fad9b75183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19002#discussion_r80633285
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/idris-modules/default.nix b/pkgs/development/idris-modules/default.nix
> @@ -6,7 +6,7 @@
>      overrideScope = f: callPackageWithScope (mkScope (fix' (extends f scope.__unfix__))) drv args;
>    };
>  
> -  mkScope = scope : pkgs // pkgs.xorg // pkgs.gnome // scope;

Maybe it was copy'n'paste from [haskell](https://github.com/NixOS/nixpkgs/commit/5898c2060433d803865df3a9af4408d0443de8b8).
In haskell there was probably a namespace conflict between gnome and a haskell package.
