From: "straight-shoota" <straight-shoota@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] crystal: 0.26.1 and introduce 0.25.1
Date: Mon, 13 May 2024 21:38:21 +0000
Message-ID: <47166.rc1599116027@nixpkgs.nixlore.dev>
In-Reply-To: <47166.patch.51076b414bea@nixpkgs.nixlore.dev>
References: <47166@nixpkgs.nixlore.dev> <47166.patch.51076b414bea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47166#discussion_r1599116027
X-GitHub-Login: straight-shoota
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
> @@ -1,93 +1,142 @@
> [...]
> +
> +    buildFlags = [
> +      "all" "docs"
> +    ];
> +
> +    FLAGS = [
> +      "--release"
> +      "--single-module" # needed for deterministic builds

@peterhoeg Do you recall why this `--single-module` is/was necessary? This flag is still used and I find it a bit odd as I don't see why this would make a difference.
It's quite inefficient to use `--single-module` because LLVM codegen cannot be parallelized.
