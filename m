From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signify: init at v24
Date: Wed, 24 Oct 2018 09:49:05 +0000
Message-ID: <48927.rc227719087@nixpkgs.nixlore.dev>
In-Reply-To: <48927.patch.c4a99a5bc8f3@nixpkgs.nixlore.dev>
References: <48927@nixpkgs.nixlore.dev> <48927.patch.c4a99a5bc8f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48927#discussion_r227719087
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/signify/default.nix b/pkgs/tools/security/signify/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, fetchurl, libbsd, pkgconfig }:
> +
> +stdenv.mkDerivation rec {
> +  name = "signify-${version}";
> +  version = "v24";
> +
> +  src = fetchurl {

Don't use fetchurl on GitHub source archives because these are regenerated from time to time and the SHA hash changes when this happens.
Instead you should use `fetchFromGitHub` or `fetchzip` (look at other packages for examples).

With both fetchers the new SHA hash will be computed over the whole content of the archive after unpacking.
You can compute it manually with `nix-prefetch-url --type sha256 --unpack https://github.com/aperezdc/signify/archive/v24.tar.gz`
