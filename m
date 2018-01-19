From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt510-qtbase: fix darwin build
Date: Fri, 19 Jan 2018 18:53:49 +0000
Message-ID: <33989.rc162702770@nixpkgs.nixlore.dev>
In-Reply-To: <33989.rc162226688@nixpkgs.nixlore.dev>
References: <33989@nixpkgs.nixlore.dev> <33989.rc162226688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33989#discussion_r162702770
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.10/default.nix b/pkgs/development/libraries/qt-5/5.10/default.nix
> @@ -37,7 +37,7 @@ let
>    srcs = import ./srcs.nix { inherit fetchurl; inherit mirror; };
>  
>    patches = {
> -    qtbase = [ ./qtbase.patch ];
> +    qtbase = [ ./qtbase.patch ] ++ optional stdenv.isDarwin ./qtbase-darwin.patch;

We could try, but I expect issues like these to keep creeping in if they don't test against it.
