From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf_{25,27,29,30,31,32}: fix build with clang 22+
Date: Sun, 27 Dec 2026 15:09:07 +0000
Message-ID: <607855.rc5066951753@nixpkgs.nixlore.dev>
In-Reply-To: <607855.rc5066595400@nixpkgs.nixlore.dev>
References: <607855@nixpkgs.nixlore.dev> <607855.rc5066595400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607855#discussion_r5066951753
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/protobuf/generic.nix b/pkgs/development/libraries/protobuf/generic.nix
> @@ -69,6 +69,16 @@ stdenv.mkDerivation (finalAttrs: {
>          hash = "sha256-SmwaUjOjjZulg/wgNmR/F5b8rhYA2wkKAjHIOxjcQdQ=";
>        })
>      ]
> +    ++ lib.optionals (lib.versions.major version == "25") [

Applied, thanks for the context!  Verified protobuf_25.9, 27.5 and 29.6 (tests included) on aarch64-darwin, and protobuf_25.9 on aarch64-linux.

While testing 32.1 on aarch64-darwin I hit a separate pre-existing flake: `MapImplTest.RandomOrdering` fails intermittently because the CRC32 map-hashing path (only taken when CRC32 intrinsics are available, e.g. ARM64 darwin) yields an insufficiently random iteration order; rolled back upstream in 37.0 via protocolbuffers/protobuf#28693.  Opened #608088 to backport it for 32-36.
