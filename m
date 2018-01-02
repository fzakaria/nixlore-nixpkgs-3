From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jemalloc: disable transparent hugepages by default on ARMv6/7
Date: Tue, 02 Jan 2018 14:19:14 +0000
Message-ID: <33260.rc159233952@nixpkgs.nixlore.dev>
In-Reply-To: <33260.patch.02e95ea0b5dc@nixpkgs.nixlore.dev>
References: <33260@nixpkgs.nixlore.dev> <33260.patch.02e95ea0b5dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33260#discussion_r159233952
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jemalloc/default.nix b/pkgs/development/libraries/jemalloc/default.nix
> @@ -1,18 +1,23 @@
> -{ stdenv, fetchurl }:
> +{ stdenv, fetchurl,
> +  # jemalloc is unable to correctly detect transparent hugepage support on
> +  # ARM (https://github.com/jemalloc/jemalloc/issues/526), and the default
> +  # kernel ARMv6/7 kernel does not enable it, so we explicitly disable support
> +  thpSupport ? !stdenv.isArm }:

I would not expose this as an option.
