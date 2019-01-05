From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] handbrake: 1.1.2 -> 1.2.0
Date: Sat, 05 Jan 2019 02:28:12 +0000
Message-ID: <52453.rc245463260@nixpkgs.nixlore.dev>
In-Reply-To: <52453.rc244903546@nixpkgs.nixlore.dev>
References: <52453@nixpkgs.nixlore.dev> <52453.rc244903546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52453#discussion_r245463260
X-GitHub-Login: Anton-Latukha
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

Moved `nv-codec-headers` to top-level.
During that also updated `nv-codec-headers` to the new release.
Done.
