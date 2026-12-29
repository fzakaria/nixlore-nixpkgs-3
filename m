From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: build DLLs for ARM64 Wine
Date: Tue, 29 Dec 2026 15:27:19 +0000
Message-ID: <596488.rc5087618653@nixpkgs.nixlore.dev>
In-Reply-To: <596488.patch.30c23bcf2172@nixpkgs.nixlore.dev>
References: <596488@nixpkgs.nixlore.dev> <596488.patch.30c23bcf2172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488#discussion_r5087618653
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229152719.KvC6i4t-_iHHUJV6o1q3WuRQ7fDGHFp47zVdz4nlwYc@z>

> diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
> @@ -28,11 +29,25 @@
> [...]
> +  withQt ? llvmPackages.stdenv.hostPlatform.isLinux,
>    qt6,
> +  windows,
> +  symlinkJoin,
>  }:
>  
>  let
> +  inherit (llvmPackages) stdenv;

Why? It's not even used consistently, it's still llvmPackages.stdenv in other places
