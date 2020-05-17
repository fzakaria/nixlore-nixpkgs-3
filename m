From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] otpgen: init at 97c7aa
Date: Sun, 17 May 2020 17:43:36 +0000
Message-ID: <87887.rc426286586@nixpkgs.nixlore.dev>
In-Reply-To: <87887.r413183280@nixpkgs.nixlore.dev>
References: <87887@nixpkgs.nixlore.dev> <87887.r413183280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87887#discussion_r426286586
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/otpgen/default.nix b/pkgs/tools/security/otpgen/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  , stdenv
> +  , makeWrapper
> +  , fetchFromGitHub
> +  , fetchpatch
> +  , cmake
> +  , pkg-config
> +  , cryptopp
> +  , qtbase

Typically, we format this as

```suggestion
{ lib
, stdenv
, makeWrapper
, fetchFromGitHub
, fetchpatch
, cmake
, pkg-config
, cryptopp
, qtbase
```

or less commonly

```suggestion
{
  lib,
  stdenv,
  makeWrapper,
  fetchFromGitHub,
  fetchpatch,
  cmake,
  pkg-config,
  cryptopp,
  qtbase,
```
