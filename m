From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: enable colors
Date: Thu, 05 Jul 2018 14:50:30 +0000
Message-ID: <42932.rc200381508@nixpkgs.nixlore.dev>
In-Reply-To: <42932.rc199952934@nixpkgs.nixlore.dev>
References: <42932@nixpkgs.nixlore.dev> <42932.rc199952934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42932#discussion_r200381508
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -203,6 +203,8 @@ rec {
>              ++ optional (elem "host"   configurePlatforms) "--host=${stdenv.hostPlatform.config}"
>              ++ optional (elem "target" configurePlatforms) "--target=${stdenv.targetPlatform.config}";
>  
> +          CLICOLOR_FORCE = 1;
> +

You could probably put it in impureEnvVars. At least, there are definitely times when you may not want colors, for instance in Eshell.
