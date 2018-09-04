From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-download: init at 0.1.1
Date: Tue, 04 Sep 2018 09:46:49 +0000
Message-ID: <44978.rc214852364@nixpkgs.nixlore.dev>
In-Reply-To: <44978.patch.9f3707d83aad@nixpkgs.nixlore.dev>
References: <44978@nixpkgs.nixlore.dev> <44978.patch.9f3707d83aad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44978#discussion_r214852364
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/cargo-download/default.nix b/pkgs/tools/package-management/cargo-download/default.nix
> @@ -0,0 +1,11 @@
> +{ stdenv, lib, fetchgit, darwin, buildPlatform
> +, buildRustCrate, defaultCrateOverrides }:
> +
> +((import ./Cargo.nix { inherit lib buildPlatform buildRustCrate fetchgit; }).cargo_download {}).override {
> +  crateOverrides = defaultCrateOverrides // {
> +    cargo-download = attrs: {
> +      buildInputs = lib.optional stdenv.isDarwin

I noticed that cargo-edit used a propagatedBuildInput for Security. I wasn't sure if I should be doing the same here. Should I be?
