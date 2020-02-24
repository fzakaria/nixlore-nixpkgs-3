From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ipmitool: migrate to openssl 1.1
Date: Mon, 24 Feb 2020 23:09:02 +0000
Message-ID: <80987.rc383568845@nixpkgs.nixlore.dev>
In-Reply-To: <80987.rc383545681@nixpkgs.nixlore.dev>
References: <80987@nixpkgs.nixlore.dev> <80987.rc383545681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80987#discussion_r383568845
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/ipmitool/default.nix b/pkgs/tools/system/ipmitool/default.nix
> @@ -12,7 +12,14 @@ stdenv.mkDerivation {
> [...]
> +  patches = [
> +    (fetchpatch {
> +      url = "https://sources.debian.org/data/main/i/ipmitool/1.8.18-6/debian/patches/0120-openssl1.1.patch";
> +      sha256 = "1xvsjxb782lzy72bnqqnsk3r5h4zl3na95s4pqn2qg7cic2mnbfk";
> +    })
> +  ];
> +
> +  postPhase = stdenv.lib.optionalString stdenv.isDarwin ''

ahh right, good catch! fixed.
