From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtkeychain: 0.7.0 -> 0.8.0, fix darwin build
Date: Wed, 14 Mar 2018 19:41:36 +0000
Message-ID: <36834.rc174587155@nixpkgs.nixlore.dev>
In-Reply-To: <36834.rc173678268@nixpkgs.nixlore.dev>
References: <36834@nixpkgs.nixlore.dev> <36834.rc173678268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36834#discussion_r174587155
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

Thanks! See #37015 for the PR making this the default.
