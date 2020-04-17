From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Afterburn module
Date: Fri, 17 Apr 2020 18:43:12 +0000
Message-ID: <68702.rc410405451@nixpkgs.nixlore.dev>
In-Reply-To: <68702.rc333258482@nixpkgs.nixlore.dev>
References: <68702@nixpkgs.nixlore.dev> <68702.rc333258482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68702#discussion_r410405451
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/afterburn/default.nix b/pkgs/tools/admin/afterburn/default.nix
> @@ -0,0 +1,39 @@
> +{ stdenv, lib, openssl, pkg-config, fetchCrate, rustPlatform }:
> +
> +(rustPlatform.buildRustPackage rec {

@arianvp This isn't a nixpkgs-maintainer perspective, but FWIW, I've had the best experience with [crate2nix](https://github.com/kolloch/crate2nix), which uses the nixpkgs `buildRustCrate` and seems to work a lot better than carnix. The other tool I've seen people have good experiences with is [naersk](https://github.com/nmattia/naersk) (builds on top of cargo, unlike crate2nix). I think crate2nix output should be suitable for upstreaming to nixpkgs.
