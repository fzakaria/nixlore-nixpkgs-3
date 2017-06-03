From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Ipmiview: 2.11.0 -> 2.12.0
Date: Sat, 03 Jun 2017 10:50:21 +0000
Message-ID: <26337.rc119984423@nixpkgs.nixlore.dev>
In-Reply-To: <26337.patch.c2d1cf5f3645@nixpkgs.nixlore.dev>
References: <26337@nixpkgs.nixlore.dev> <26337.patch.c2d1cf5f3645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26337#discussion_r119984423
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ipmiview/default.nix b/pkgs/applications/misc/ipmiview/default.nix
> @@ -4,12 +4,13 @@ assert stdenv.isLinux;
> [...]
> +   version = "2.12.0";
> +   buildVersion = "160804";
>  
> -   src = fetchurl {
> -     url = "ftp://ftp.supermicro.com/utility/IPMIView/Linux/IPMIView_V2.11.0_bundleJRE_Linux_x64_${version}.tar.gz";
> -     sha256 = "1rv9j0id7i2ipm25n60bpfdm1gj44xg2aj8rnx4s6id3ln90q121";
> -   };
> +   src = pkgs.fetchurl {

pkgs is wrong here.
