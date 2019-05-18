From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] boot.kernelPackages: check for conflicts
Date: Sat, 18 May 2019 05:02:01 +0000
Message-ID: <58207.rc285329481@nixpkgs.nixlore.dev>
In-Reply-To: <58207.patch.31c3a53dc309@nixpkgs.nixlore.dev>
References: <58207@nixpkgs.nixlore.dev> <58207.patch.31c3a53dc309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58207#discussion_r285329481
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15347,7 +15347,8 @@ in
>  
>      phc-intel = callPackage ../os-specific/linux/phc-intel { };
>  
> -    prl-tools = callPackage ../os-specific/linux/prl-tools { };
> +    # Disable for kernels 4.15 and above due to compatibility issues
> +    prl-tools = if stdenv.lib.versionOlder kernel.version "4.15" then null else callPackage ../os-specific/linux/prl-tools { };

Only noticed because my configuration didn't eval ;), this condition I think is wrong (or the null should be on the other side of the branch or something).
