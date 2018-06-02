From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Disable installing frameworks for qt
Date: Sat, 02 Jun 2018 16:22:02 +0000
Message-ID: <40187.rc192563724@nixpkgs.nixlore.dev>
In-Reply-To: <40187.patch.c4cac55d6979@nixpkgs.nixlore.dev>
References: <40187@nixpkgs.nixlore.dev> <40187.patch.c4cac55d6979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40187#discussion_r192563724
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/mkDerivation.nix b/pkgs/development/libraries/qt-5/mkDerivation.nix
> @@ -16,6 +16,9 @@ let
>        optional (!debug) "-DQT_NO_DEBUG"
>        ++ lib.toList (args.NIX_CFLAGS_COMPILE or []);
>  
> +    configureFlags = [ "-no-framework" ]
> +                  ++ (args.configureFlags or []);

@matthewbauer This broke `audaciousQt5` (https://hydra.nixos.org/build/74997027) and is out of place here because it is used for all packages defined with `libsForQt5.callPackage`. Could you move `-no-framework` away?
