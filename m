From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC/RDY] kernelmptcp: 0.91.3 -> 0.92.1
Date: Thu, 02 Nov 2017 11:45:26 +0000
Message-ID: <29226.rc148508307@nixpkgs.nixlore.dev>
In-Reply-To: <29226.rc148464097@nixpkgs.nixlore.dev>
References: <29226@nixpkgs.nixlore.dev> <29226.rc148464097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29226#discussion_r148508307
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12161,11 +12161,12 @@ with pkgs;
> [...]
>    };
>  
> +  # linux mptcp is based on the 4.4 kernel
>    linux_mptcp = callPackage ../os-specific/linux/kernel/linux-mptcp.nix {
>      kernelPatches =
>        [ kernelPatches.bridge_stp_helper
>          kernelPatches.p9_fixes
> -        kernelPatches.DCCP_double_free_vulnerability_CVE-2017-6074

either I am tired or you are checking out the wrong branch ? I do see the DCCP lines in pkgs/os-specific/linux/kernel/patches.nix prefixed with a '-' in https://patch-diff.githubusercontent.com/raw/NixOS/nixpkgs/pull/29226.diff
