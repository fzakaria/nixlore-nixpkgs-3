From: "progval" <progval@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust: bootstrap from source
Date: Sun, 19 Apr 2020 12:06:24 +0000
Message-ID: <85542.rc410889489@nixpkgs.nixlore.dev>
In-Reply-To: <85542.rc410888481@nixpkgs.nixlore.dev>
References: <85542@nixpkgs.nixlore.dev> <85542.rc410888481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85542#discussion_r410889489
X-GitHub-Login: progval
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/mrustc/patches/0001-use-shared-mrustc-minicargo.patch b/pkgs/development/compilers/mrustc/patches/0001-use-shared-mrustc-minicargo.patch
> @@ -0,0 +1,21 @@
> [...]
> +@@ -25,8 +25,8 @@
> + 
> + OUTDIR := output$(OUTDIR_SUF)/
> + 
> +-MRUSTC := bin/mrustc
> +-MINICARGO := tools/bin/minicargo
> ++MRUSTC ?= bin/mrustc
> ++MINICARGO ?= tools/bin/minicargo

I use `?=` to set them from the environment to a real path, to limit the changes needed to the Makefile (they are both used as target names). If we want this patch to be upstreamed, `=` isn't an option afaict.
