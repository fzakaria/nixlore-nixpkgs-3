From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update terragrunt to latest release 0.12.5
Date: Wed, 03 May 2017 19:20:57 +0000
Message-ID: <25472.rc114631072@nixpkgs.nixlore.dev>
In-Reply-To: <25472.patch.8fd28cb47048@nixpkgs.nixlore.dev>
References: <25472@nixpkgs.nixlore.dev> <25472.patch.8fd28cb47048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25472#discussion_r114631072
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18387,6 +18387,10 @@ with pkgs;
>    terraform = terraform_0_9;
>  
>    terragrunt = callPackage ../applications/networking/cluster/terragrunt {
> +    terraform = terraform;

You don't need the `terraform = terraform` here, you can just do `callPackage ../applications/networking/cluster/terragrunt {}`
