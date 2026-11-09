From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] git-chain: 0-unstable-2025-03-25 -> 0.0.15, fix build
Date: Mon, 09 Nov 2026 19:04:43 +0000
Message-ID: <585644.rc4516769158@nixpkgs.nixlore.dev>
In-Reply-To: <585644.patch.7dd3099f1be0@nixpkgs.nixlore.dev>
References: <585644@nixpkgs.nixlore.dev> <585644.patch.7dd3099f1be0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585644#discussion_r4516769158
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261109190443.FkIL_oUgS28PbX4NIWr6cSplTWGeMmm2W1QEPqeaGbg@z>

> diff --git a/pkgs/by-name/gi/git-chain/package.nix b/pkgs/by-name/gi/git-chain/package.nix
> @@ -3,27 +3,28 @@
> [...]
>    __structuredAttrs = true;
>  
>    src = fetchFromGitHub {
>      owner = "dashed";
>      repo = "git-chain";
> -    rev = "f6a6d365e6e3cce15e74649a421044a01fb4f68f";
> -    hash = "sha256-lOAURUhR2Ts1DF8yW0WnovSWeZFC8UwR6j4cxoreonY=";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
