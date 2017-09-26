From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt59.qtbase: fix darwin build so qtdeclarative can build
Date: Tue, 26 Sep 2017 20:34:53 +0000
Message-ID: <29812.rc141175692@nixpkgs.nixlore.dev>
In-Reply-To: <29812.patch.9dd335e2bb13@nixpkgs.nixlore.dev>
References: <29812@nixpkgs.nixlore.dev> <29812.patch.9dd335e2bb13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29812#discussion_r141175692
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.9/qtbase/default.nix b/pkgs/development/libraries/qt-5/5.9/qtbase/default.nix
> @@ -45,7 +45,7 @@ stdenv.mkDerivation {
>        libjpeg libpng libtiff
>      ]
>  
> -    ++ lib.optional mesaSupported mesa
> +    ++ lib.optional (mesaSupported && !stdenv.isDarwin) mesa

This already defaults to false on darwin.
