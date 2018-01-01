From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jemalloc: disable transparent hugepages by default on ARMv6/7
Date: Mon, 01 Jan 2018 13:33:46 +0000
Message-ID: <33260.rc159155950@nixpkgs.nixlore.dev>
In-Reply-To: <33260.patch.02e95ea0b5dc@nixpkgs.nixlore.dev>
References: <33260@nixpkgs.nixlore.dev> <33260.patch.02e95ea0b5dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33260#discussion_r159155950
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jemalloc/default.nix b/pkgs/development/libraries/jemalloc/default.nix
> @@ -1,18 +1,24 @@
> -{ stdenv, fetchurl }:
> +{ stdenv, fetchurl,
> +  # jemalloc is unable to correctly detect transparent hugepage support on
> +  # ARM, and the default kernel ARMv6/7 kernel does not enable it, so we
> +  # explicitly disable support
> +  thpSupport ? stdenv.system != "armv7l-linux" &&

Use: `stdenv.isArm`.
