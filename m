From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Openttd license & add myself as maintainer
Date: Sat, 02 Jan 2027 01:46:23 +0000
Message-ID: <608788.rc5120027846@nixpkgs.nixlore.dev>
In-Reply-To: <608788.patch.aea906c34b47@nixpkgs.nixlore.dev>
References: <608788@nixpkgs.nixlore.dev> <608788.patch.aea906c34b47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608788#discussion_r5120027846
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openttd/package.nix b/pkgs/by-name/op/openttd/package.nix
> @@ -187,8 +187,26 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +        mit # src/3rdparty/fmt, src/3rdparty/nlohmann, src/3rdparty/opengl, src/3rdparty/openttd_social_integration_api
> +        boost # src/3rdparty/catch2
> +        unicodeTOU # src/3rdparty/icu
> +        (OR [
> +          bsd2
> +          cc0
> +        ]) # src/3rdparty/monocypher
> +        asl20 # src/3rdparty/llvm/CheckAtomic.cmake

The path given is incorrect.

```suggestion
        asl20 # cmake/3rdparty/llvm/CheckAtomic.cmake
```
