From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trilium: 0.40.7 -> 0.42.1
Date: Tue, 28 Apr 2020 22:03:07 +0000
Message-ID: <86192.rc416951217@nixpkgs.nixlore.dev>
In-Reply-To: <86192.patch.3ed9beca2b97@nixpkgs.nixlore.dev>
References: <86192@nixpkgs.nixlore.dev> <86192.patch.3ed9beca2b97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86192#discussion_r416951217
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7095,7 +7095,7 @@ in
>      trilium-desktop
>      trilium-server
>      ;
> -  trilium = trilium-desktop;
> +  trilium = lib.warn ''The 'trilium' package is deprecated. Use 'trilium-desktop' instead.''  trilium-desktop;

I think we do deprecations in `top-level/aliases.nix`, e.g.: https://github.com/NixOS/nixpkgs/blob/7610f0417b2f3c42f99ff1f30f8224007fb31a20/pkgs/top-level/aliases.nix#L59
