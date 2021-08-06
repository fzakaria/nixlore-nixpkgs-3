From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Add Crossfire and Deliantra multiplayer RPG servers
Date: Fri, 06 Aug 2021 07:32:26 +0000
Message-ID: <66415.rc684014356@nixpkgs.nixlore.dev>
In-Reply-To: <66415.patch.10005589c301@nixpkgs.nixlore.dev>
References: <66415@nixpkgs.nixlore.dev> <66415.patch.10005589c301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66415#discussion_r684014356
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/blitz/default.nix b/pkgs/development/libraries/blitz/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +# Activate serialization through Boost.Serialize?
> +, enableSerialization ? true, boost ? null
> +
> +# Activate test-suite?
> +# WARNING: Some of the tests require up to 1700MB of memory to compile.
> +, doCheck ? true
> +
> +}:

```suggestion
{ stdenv, lib, fetchurl, pkg-config, gfortran, texinfo, python
# Select SIMD alignment width (in bytes) for vectorization.
, simdWidth ? 1
# Pad arrays to simdWidth by default?
# Note: Only useful if simdWidth > 1
, enablePadding ? false
, enableSerialization ? true, boost
# WARNING: Some of the tests require up to 1700MB of memory to compile.
, doCheck ? true
}:
```
