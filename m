From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openssl: 1.1.0 -> 1.1.1
Date: Tue, 11 Sep 2018 17:20:16 +0000
Message-ID: <46524.rc216750996@nixpkgs.nixlore.dev>
In-Reply-To: <46524.patch.9cef3ee98551@nixpkgs.nixlore.dev>
References: <46524@nixpkgs.nixlore.dev> <46524.patch.9cef3ee98551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46524#discussion_r216750996
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/powerline-rs/default.nix b/pkgs/tools/misc/powerline-rs/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, lib, rustPlatform, fetchFromGitHub, pkgconfig, file, perl, curl, cmake, openssl_1_1_0, libssh2, libgit2, libzip, Security }:
> +{ stdenv, lib, rustPlatform, fetchFromGitHub, pkgconfig, file, perl, curl, cmake, openssl_1_1, libssh2, libgit2, libzip, Security }:

Could you use `openssl` here, and call `powerline-rs` with `openssl = openssl_1_1` in `all-packages.nix`?
