From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Mptcp tools
Date: Tue, 25 Jun 2019 09:56:18 +0000
Message-ID: <62981.rc297104724@nixpkgs.nixlore.dev>
In-Reply-To: <62981.patch.e775f2ddd2f2@nixpkgs.nixlore.dev>
References: <62981@nixpkgs.nixlore.dev> <62981.patch.e775f2ddd2f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62981#discussion_r297104724
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15685,6 +15687,9 @@ in
>    nettools = if stdenv.isLinux then callPackage ../os-specific/linux/net-tools { }
>               else unixtools.nettools;
>  
> +  nettools_mptcp = if stdenv.isLinux then callPackage ../os-specific/linux/net-tools/mptcp.nix { }
> +             else unixtools.nettools;

This makes little sense as you would rather see nettols_mptcp fail than installing unixtools.nettools without warnings. This is a good fallback for `nettols` but not for `nettols_mptcp`
