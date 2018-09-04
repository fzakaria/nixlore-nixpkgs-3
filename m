From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] binutils: use shared libs
Date: Tue, 04 Sep 2018 20:39:37 +0000
Message-ID: <46056.rc215059233@nixpkgs.nixlore.dev>
In-Reply-To: <46056.rc215052256@nixpkgs.nixlore.dev>
References: <46056@nixpkgs.nixlore.dev> <46056.rc215052256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46056#discussion_r215059233
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
> @@ -1,18 +1,23 @@
> [...]
> +# Enabling all targets increases output size to a multiple.
> +, withAllTargets ? false, libbfd, libopcodes
> +, enableShared ? true
>  , noSysDirs, gold ? true, bison ? null
>  }:
>  
>  let
> +  reuseLibs = enableShared && withAllTargets;

So far the design is that you have "simple" versions of the libs inside the binutils derivation, and then those more "featureful" variants built separately for use by other packages.
