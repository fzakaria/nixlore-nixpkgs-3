From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtkeychain: 0.7.0 -> 0.8.0, fix darwin build
Date: Mon, 12 Mar 2018 01:05:50 +0000
Message-ID: <36834.rc173678268@nixpkgs.nixlore.dev>
In-Reply-To: <36834.patch.02e269d0ea2a@nixpkgs.nixlore.dev>
References: <36834@nixpkgs.nixlore.dev> <36834.patch.02e269d0ea2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36834#discussion_r173678268
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qtkeychain/default.nix b/pkgs/development/libraries/qtkeychain/default.nix
> @@ -16,16 +18,26 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> -  cmakeFlags = [ "-DQT_TRANSLATIONS_DIR=share/qt/translations" ];
> +  cmakeFlags = [ "-DQT_TRANSLATIONS_DIR=share/qt/translations" ]
> +    ++ stdenv.lib.optional stdenv.isDarwin [
> +       # correctly detect the compiler
> +       # for details see cmake --help-policy CMP0025
> +       "-DCMAKE_POLICY_DEFAULT_CMP0025=NEW"

Would it make sense to set this globally? I think this is the behavior we always want but it might not make a difference for most CMake projects.
