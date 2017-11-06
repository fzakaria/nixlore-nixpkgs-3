From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: 1.0.2 -> 1.0.3
Date: Mon, 06 Nov 2017 02:09:50 +0000
Message-ID: <31299.rc148982009@nixpkgs.nixlore.dev>
In-Reply-To: <31299.patch.0cc1cf74075d@nixpkgs.nixlore.dev>
References: <31299@nixpkgs.nixlore.dev> <31299.patch.0cc1cf74075d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31299#discussion_r148982009
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
> @@ -28,13 +28,14 @@ let
> [...]
> -  name = "qutebrowser-${version}";
> -  version = "1.0.2";
> +  name = "qutebrowser-${version}${fix_postfix}";
> +  fix_postfix = "-1";
> +  version = "1.0.3";
>    namePrefix = "";
>  
>    src = fetchurl {

Please use ```fetchFromGitHub``` instead of ```fetchurl```.
