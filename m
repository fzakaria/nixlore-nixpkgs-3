From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.imageio: 2.4.1 -> 2.5.0
Date: Thu, 21 Feb 2019 10:06:16 +0000
Message-ID: <56135.rc258858194@nixpkgs.nixlore.dev>
In-Reply-To: <56135.rc258832906@nixpkgs.nixlore.dev>
References: <56135@nixpkgs.nixlore.dev> <56135.rc258832906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56135#discussion_r258858194
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2794,6 +2794,8 @@ in {
>  
>    imageio = callPackage ../development/python-modules/imageio { };
>  
> +  imageio-ffmpeg = disabledIf isPy27 (callPackage ../development/python-modules/imageio-ffmpeg { });

I don't understand. imageio-ffmpeg needs Python 3. Is it wrong to disable the package for 2.7 here?
