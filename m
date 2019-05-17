From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] boot.kernelPackages: check for conflicts
Date: Fri, 17 May 2019 09:31:30 +0000
Message-ID: <58207.rc285048008@nixpkgs.nixlore.dev>
In-Reply-To: <58207.rc284485211@nixpkgs.nixlore.dev>
References: <58207@nixpkgs.nixlore.dev> <58207.rc284485211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58207#discussion_r285048008
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14784,7 +14784,7 @@ in
>  
>      ati_drivers_x11 = callPackage ../os-specific/linux/ati-drivers { };
>  
> -    blcr = callPackage ../os-specific/linux/blcr { };
> +    blcr = if builtins.compareVersions "3.18" kernel.version == 1 then callPackage ../os-specific/linux/blcr { } else null;

fixed
