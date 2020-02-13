From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchgit: add SRI hash support
Date: Thu, 13 Feb 2020 09:17:56 +0000
Message-ID: <79987.rc378735698@nixpkgs.nixlore.dev>
In-Reply-To: <79987.patch.87086e2ea6b1@nixpkgs.nixlore.dev>
References: <79987@nixpkgs.nixlore.dev> <79987.patch.87086e2ea6b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79987#discussion_r378735698
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
> @@ -12,7 +12,22 @@
> [...]
>    in "${if matched == null then base else builtins.head matched}${appendShort}";
>  in
> -{ url, rev ? "HEAD", md5 ? "", sha256 ? "", leaveDotGit ? deepClone
> +{ url
> +, rev ? "HEAD"
> +
> +, # SRI hash.
> +  hash ? ""

This should be called `narHash` for consistency with `builtins.fetchX` (https://github.com/NixOS/nix/commit/d4df99a3349cf2228a8ee78dea320afef86eb3ba).
