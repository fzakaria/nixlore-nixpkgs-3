From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssb-patchwork: fix GTK file selection dialog
Date: Thu, 26 Mar 2020 23:07:53 +0000
Message-ID: <83410.rc398944600@nixpkgs.nixlore.dev>
In-Reply-To: <83410.patch.36aec4da811d@nixpkgs.nixlore.dev>
References: <83410@nixpkgs.nixlore.dev> <83410.patch.36aec4da811d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83410#discussion_r398944600
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ssb/patchwork/default.nix b/pkgs/applications/networking/ssb/patchwork/default.nix
> @@ -29,16 +30,20 @@ let
>      categories = "Network;";
>    };
>  
> -in
> -  symlinkJoin {
> -    inherit name;
> -    paths = [ binary ];
> +in stdenvNoCC.mkDerivation {

I don't really get why we have to use the `NoCC` version here? It has little benefit.
