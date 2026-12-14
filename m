From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sandbox-runtime: build apply-seccomp on linux
Date: Mon, 14 Dec 2026 22:37:02 +0000
Message-ID: <602505.rc4921311573@nixpkgs.nixlore.dev>
In-Reply-To: <602505.patch.c6c976bcb5cb@nixpkgs.nixlore.dev>
References: <602505@nixpkgs.nixlore.dev> <602505.patch.c6c976bcb5cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602505#discussion_r4921311573
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214223702.kvM72j-SXSX9kjOFX0GzaL7DaLC8i7Pkaq6LxZsgZVM@z>

> diff --git a/pkgs/by-name/sa/sandbox-runtime/package.nix b/pkgs/by-name/sa/sandbox-runtime/package.nix
> @@ -31,6 +32,21 @@ buildNpmPackage (finalAttrs: {
> [...]
> +
> +  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
> +    pkgsStatic.libseccomp
> +    stdenv.cc.libc.static
> +  ];
> +
> +  postBuild = lib.optionalString stdenv.hostPlatform.isLinux ''
> +    # node can't resolve .ts from .js

```suggestion
  # node can't resolve .ts from .js
  postBuild = lib.optionalString stdenv.hostPlatform.isLinux ''
```
Nit: don't put comments in Nix strings.
