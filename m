From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aspino: fix build
Date: Sat, 17 Mar 2018 11:56:29 +0000
Message-ID: <36933.rc175255994@nixpkgs.nixlore.dev>
In-Reply-To: <36933.patch.29bc0a00a1e3@nixpkgs.nixlore.dev>
References: <36933@nixpkgs.nixlore.dev> <36933.patch.29bc0a00a1e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36933#discussion_r175255994
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/aspino/default.nix b/pkgs/applications/science/logic/aspino/default.nix
> @@ -1,34 +1,48 @@
> -{ stdenv, fetchFromGitHub, zlib, boost, glucose }:
> +{ stdenv, fetchurl, fetchFromGitHub, zlib, boost, glucose }:
> +
> +let
> +  glucose' = glucose.overrideAttrs (_: {

We don't even need to build glucose here, we just need the sources.  Please remove the override and just use `glucoseSrc = fetchurl ...`.

It's unfortunate that upstream did not manage to use versioned tarballs, but there's nothing we can do about that.
