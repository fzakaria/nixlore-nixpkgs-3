From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] modex: add modex analysis tool package
Date: Thu, 19 Oct 2017 07:41:37 +0000
Message-ID: <30571.rc145620270@nixpkgs.nixlore.dev>
In-Reply-To: <30571.patch.aadc9b3eed26@nixpkgs.nixlore.dev>
References: <30571@nixpkgs.nixlore.dev> <30571.patch.aadc9b3eed26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30571#discussion_r145620270
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/modex/default.nix b/pkgs/development/tools/analysis/modex/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  propagatedBuildInputs = [ ];
> +
> +  buildInputs = [ bison flex ];
> +
> +  meta = {
> +    description = "Mechanical extraction of verification models from implementation level C code for spin.";
> +    platforms = stdenv.lib.platforms.all;
> +    license = stdenv.lib.licenses.free;

Looks like this is `unfreeRedistributable`, from modex.c:

``` c
/* Copyright (c) 2000-2003 by Lucent Technologies - Bell Laboratories     */
/* All Rights Reserved.  This software is for educational purposes only.  */
/* Permission is given to distribute this code provided that this intro-  */
/* ductory message is not removed and no monies are exchanged.            */
/* No guarantee is expressed or implied by the distribution of this code. */
/* Software written by Gerard J. Holzmann based on the public domain      */
/* ANSI-C parser Ctree Version 0.14 from Shaun Flisakowski                */
/* Extensions (c) 2004-2014 by Caltech/JPL Pasadena, CA 91109             */
```

The "no monies" part I would say makes it nonfree.
