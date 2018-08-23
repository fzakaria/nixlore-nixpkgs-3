From: "CrystalGamma" <CrystalGamma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [RFC] ppc64le enablement
Date: Thu, 23 Aug 2018 11:48:22 +0000
Message-ID: <45340.rc212277770@nixpkgs.nixlore.dev>
In-Reply-To: <45340.rc212009161@nixpkgs.nixlore.dev>
References: <45340@nixpkgs.nixlore.dev> <45340.rc212009161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45340#discussion_r212277770
X-GitHub-Login: CrystalGamma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/musl/default.nix b/pkgs/os-specific/linux/musl/default.nix
> @@ -61,11 +61,12 @@ stdenv.mkDerivation rec {
>      configureFlagsArray+=("--syslibdir=$out/lib")
>    '';
>  
> +  CFLAGS="-fstack-protector-strong" + lib.optionalString hostPlatform.isPower " -mlong-double-64";

The original problem is that long double defaults to 128-bits on ppc64le (even without `--with-long-double-128` which is required for glibc interestingly) but musl wants 64-bit long double.
