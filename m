From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt510-qtbase: fix darwin build
Date: Thu, 18 Jan 2018 01:17:27 +0000
Message-ID: <33989.rc162226688@nixpkgs.nixlore.dev>
In-Reply-To: <33989.patch.62633d060594@nixpkgs.nixlore.dev>
References: <33989@nixpkgs.nixlore.dev> <33989.patch.62633d060594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33989#discussion_r162226688
X-GitHub-Login: ttuegel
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

Does this patch need to be updated from version to version?
