From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] NetBSD cross compiling
Date: Sun, 07 Apr 2019 07:35:38 +0000
Message-ID: <55023.rc272821654@nixpkgs.nixlore.dev>
In-Reply-To: <55023.patch.aab8c7ba437d@nixpkgs.nixlore.dev>
References: <55023@nixpkgs.nixlore.dev> <55023.patch.aab8c7ba437d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55023#discussion_r272821654
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23258,8 +23260,10 @@ in
>  
>    fts = if stdenv.hostPlatform.isMusl then netbsd.fts else null;
>  
> -  inherit (recurseIntoAttrs (callPackages ../os-specific/bsd { }))
> -          netbsd;
> +  netbsd = callPackages ../os-specific/bsd/netbsd {};

This removed `recurseIntoAttrs` and thus the packages [aren't built by Hydra anymore](https://hydra.nixos.org/eval/1512985?filter=&compare=1512944&full=#tabs-removed).  Was that intentional?
