From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust: bootstrap from source
Date: Sun, 19 Apr 2020 12:00:49 +0000
Message-ID: <85542.rc410888481@nixpkgs.nixlore.dev>
In-Reply-To: <85542.patch.c214df698ba9@nixpkgs.nixlore.dev>
References: <85542@nixpkgs.nixlore.dev> <85542.patch.c214df698ba9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85542#discussion_r410888481
X-GitHub-Login: alyssais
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

Does `=` work here?
