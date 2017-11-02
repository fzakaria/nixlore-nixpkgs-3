From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC/RDY] kernelmptcp: 0.91.3 -> 0.92.1
Date: Thu, 02 Nov 2017 12:15:32 +0000
Message-ID: <29226.rc148514514@nixpkgs.nixlore.dev>
In-Reply-To: <29226.rc148464097@nixpkgs.nixlore.dev>
References: <29226@nixpkgs.nixlore.dev> <29226.rc148464097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29226#discussion_r148514514
X-GitHub-Login: globin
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

Sorry not sure how I missed that
