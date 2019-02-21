From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.imageio: 2.4.1 -> 2.5.0
Date: Thu, 21 Feb 2019 12:55:38 +0000
Message-ID: <56135.rc258914247@nixpkgs.nixlore.dev>
In-Reply-To: <56135.rc258832906@nixpkgs.nixlore.dev>
References: <56135@nixpkgs.nixlore.dev> <56135.rc258832906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56135#discussion_r258914247
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2794,6 +2794,8 @@ in {
>  
>    imageio = callPackage ../development/python-modules/imageio { };
>  
> +  imageio-ffmpeg = disabledIf isPy27 (callPackage ../development/python-modules/imageio-ffmpeg { });

Yes, please use `disabled = !isPy3k` in the expression instead.
