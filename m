From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] blobfuse: init at 1.0.1-RC-Preview
Date: Tue, 17 Apr 2018 18:57:16 +0000
Message-ID: <39073.rc182190560@nixpkgs.nixlore.dev>
In-Reply-To: <39073.patch.9479237045f9@nixpkgs.nixlore.dev>
References: <39073@nixpkgs.nixlore.dev> <39073.patch.9479237045f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39073#discussion_r182190560
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/blobfuse/default.nix b/pkgs/tools/filesystems/blobfuse/default.nix
> @@ -0,0 +1,38 @@
> +{ stdenv, fetchFromGitHub, cmake, pkgconfig, curl, gnutls, libgcrypt, libuuid, fuse }:
> +
> +stdenv.mkDerivation rec {
> +  name = "blobfuse";

The `name` attribute should also contain the version: `name = "blobfuse-${version}";`.
