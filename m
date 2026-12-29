From: "fractuscontext" <fractuscontext@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: build DLLs for ARM64 Wine
Date: Tue, 29 Dec 2026 16:01:24 +0000
Message-ID: <596488.rc5087995171@nixpkgs.nixlore.dev>
In-Reply-To: <596488.rc5087618653@nixpkgs.nixlore.dev>
References: <596488@nixpkgs.nixlore.dev> <596488.rc5087618653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488#discussion_r5087995171
X-GitHub-Login: fractuscontext
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

Make sense
