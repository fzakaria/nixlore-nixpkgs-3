From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azcopy: 10.0.1 -> 10.3.2
Date: Sat, 07 Dec 2019 23:32:14 +0000
Message-ID: <73613.rc355149818@nixpkgs.nixlore.dev>
In-Reply-To: <73613.r328580160@nixpkgs.nixlore.dev>
References: <73613@nixpkgs.nixlore.dev> <73613.r328580160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73613#discussion_r355149818
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -712,7 +712,9 @@ in
>  
>    azure-cli = callPackage ../tools/admin/azure-cli { python = python3; };
>  
> -  azure-storage-azcopy = callPackage ../development/tools/azcopy { };
> +  azure-storage-azcopy = callPackage ../development/tools/azcopy {
> +    buildGoModule = buildGo112Module;

I've merged https://github.com/NixOS/nixpkgs/pull/74811 so this should not be necessary
