From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-update: init at 1.5.2
Date: Thu, 17 May 2018 20:39:28 +0000
Message-ID: <40575.rc189093794@nixpkgs.nixlore.dev>
In-Reply-To: <40575.rc189073502@nixpkgs.nixlore.dev>
References: <40575@nixpkgs.nixlore.dev> <40575.rc189073502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40575#discussion_r189093794
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/cargo-update/default.nix b/pkgs/tools/package-management/cargo-update/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, defaultCrateOverrides, fetchFromGitHub, cmake, libssh2, libgit2, openssl, zlib }:
> +
> +((import ./cargo-update.nix).cargo_update {}).override {

As mentioned in the PR description: I need to use `carnix` because `rustPlatform.buildRustPackage` depends on having an up-to-date `Cargo.lock` at the root of the `src`, but in the repo is no `Cargo.lock` checked in.
