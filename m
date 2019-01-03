From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] handbrake: 1.1.2 -> 1.2.0
Date: Thu, 03 Jan 2019 02:31:21 +0000
Message-ID: <52453.rc244903546@nixpkgs.nixlore.dev>
In-Reply-To: <52453.patch.9f6e6f9b31e1@nixpkgs.nixlore.dev>
References: <52453@nixpkgs.nixlore.dev> <52453.patch.9f6e6f9b31e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52453#discussion_r244903546
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
> @@ -1,72 +1,70 @@
> [...]
> +                 libgudev ? null,
> +                 hicolor-icon-theme ? null,
>    useFdk ? false, fdk_aac ? null
>  }:
>  
> +let
> +
> +  nv-codec-headers = callPackage ../../../development/libraries/ffmpeg-full/nv-codec-headers.nix { };

Why are you using callPackage here when you can simply pass in ```nv-codec-headers``` to the main function?
