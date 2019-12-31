From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackagesFor: wireguard: respect supported kernel versions
Date: Tue, 31 Dec 2019 00:27:05 +0000
Message-ID: <76722.rc362127014@nixpkgs.nixlore.dev>
In-Reply-To: <76722.rc362126923@nixpkgs.nixlore.dev>
References: <76722@nixpkgs.nixlore.dev> <76722.rc362126923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76722#discussion_r362127014
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16495,7 +16495,9 @@ in
>        virtualbox = pkgs.virtualboxHardened;
>      };
>  
> -    wireguard = callPackage ../os-specific/linux/wireguard { };
> +    wireguard = if (
> +      (stdenv.lib.versionAtLeast kernel.version "3.10") && (stdenv.lib.versionOlder kernel.version "5.6")

stdenv contains lib for convenience, but since you're at the top-level package scope, it's available anyway.
