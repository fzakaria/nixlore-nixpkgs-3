From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sources: Add explicitSource
Date: Wed, 06 Mar 2019 21:23:32 +0000
Message-ID: <56985.rc263141385@nixpkgs.nixlore.dev>
In-Reply-To: <56985.patch.d3dcd7168343@nixpkgs.nixlore.dev>
References: <56985@nixpkgs.nixlore.dev> <56985.patch.d3dcd7168343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56985#discussion_r263141385
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/sources.nix b/lib/sources.nix
> @@ -101,4 +101,201 @@ rec {
> [...]
> +      srcDirs ? [],
> +      # Explicit list of files that should be taken in.
> +      srcFiles ? [],
> +      # Exclude dotfiles/dirs by default (unless they are matched explicitly)?
> +      excludeHidden ? true,
> +      # If any of the path components given here appears anywhere in the path,
> +      # (e.g. X in `.../X/...`), the path is excluded (unless matched explicitly).
> +      # Example: `pathComponentExcludes = ["gen", "build"]`.

`["gen", "build"]` -> `["gen" "build"]`
