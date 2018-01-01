From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jemalloc: disable transparent hugepages by default on ARMv6/7
Date: Mon, 01 Jan 2018 15:25:48 +0000
Message-ID: <33260.rc159157894@nixpkgs.nixlore.dev>
In-Reply-To: <33260.rc159155950@nixpkgs.nixlore.dev>
References: <33260@nixpkgs.nixlore.dev> <33260.rc159155950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33260#discussion_r159157894
X-GitHub-Login: flokli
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

I'd also add a link to https://github.com/jemalloc/jemalloc/issues/526 in the comments, so we know when we can strip this.
