From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Mptcp tools
Date: Wed, 26 Jun 2019 03:40:39 +0000
Message-ID: <62981.rc297473365@nixpkgs.nixlore.dev>
In-Reply-To: <62981.rc297104724@nixpkgs.nixlore.dev>
References: <62981@nixpkgs.nixlore.dev> <62981.rc297104724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62981#discussion_r297473365
X-GitHub-Login: teto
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

I've removed the if.
