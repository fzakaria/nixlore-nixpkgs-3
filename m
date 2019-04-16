From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adding the sed replacement sd, written in rust
Date: Tue, 16 Apr 2019 16:21:51 +0000
Message-ID: <54761.rc275883609@nixpkgs.nixlore.dev>
In-Reply-To: <54761.patch.9eebb7cc20bd@nixpkgs.nixlore.dev>
References: <54761@nixpkgs.nixlore.dev> <54761.patch.9eebb7cc20bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54761#discussion_r275883609
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/default.nix b/pkgs/tools/misc/default.nix
> @@ -0,0 +1,52 @@
> +{ stdenv, fetchFromGitHub, rustPlatform, cmake, perl, pkgconfig, zlib
> +, darwin, libiconv
> +}:
> +
> +with rustPlatform;
> +
> +buildRustPackage rec {
> +  name = "sd-${version}";

Could use `pname = "sd"` instead.
