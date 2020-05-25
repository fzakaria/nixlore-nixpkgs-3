From: "msfjarvis" <msfjarvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: increase parallelism on aarch64
Date: Mon, 25 May 2020 06:59:06 +0000
Message-ID: <78347.rc429762471@nixpkgs.nixlore.dev>
In-Reply-To: <78347.patch.9f270b37946f@nixpkgs.nixlore.dev>
References: <78347@nixpkgs.nixlore.dev> <78347.patch.9f270b37946f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78347#discussion_r429762471
X-GitHub-Login: msfjarvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -278,14 +278,24 @@ let
> [...]
> +        if stdenv.isAarch64 then
> +          # The hydra aarch64 builders have a lot of memory (typically 128gb) and
> +          # optimize for parallelism for many builds with each build using few
> +          # cores. Halving the number of cores will cause build timeouts, even with
> +          # the 2 day limit.
> +          "-j$NIX_BUILD_CORES -l$NIX_BUILD_CORES"
> +        else
> +          # Build paralelism: on Hydra the build was frequently running into memory

Unrelated nit: while we're here it might be worth fixing the paralelism typo to parallelism
