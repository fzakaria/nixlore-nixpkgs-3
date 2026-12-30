From: "fractuscontext" <fractuscontext@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: build DLLs for ARM64 Wine
Date: Wed, 30 Dec 2026 08:34:32 +0000
Message-ID: <596488.rc5095924861@nixpkgs.nixlore.dev>
In-Reply-To: <596488.rc5087566858@nixpkgs.nixlore.dev>
References: <596488@nixpkgs.nixlore.dev> <596488.rc5087566858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596488#discussion_r5095924861
X-GitHub-Login: fractuscontext
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
> @@ -251,6 +308,17 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
> [...]
> +      ''
> +        runHook preInstall
> +        install -Dm644 -t $out/lib/wine/aarch64-windows Bin/lib${dll}.dll
> +        runHook postInstall
> +      ''
> +    else
> +      null;
> +

Removed in the latest push.
