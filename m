From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kata-runtime: 3.32.0 -> 4.2.0, switch to rust runtime
Date: Sat, 10 Oct 2026 16:44:45 +0000
Message-ID: <572500.rc4238389523@nixpkgs.nixlore.dev>
In-Reply-To: <572500.patch.95ad44edf0d1@nixpkgs.nixlore.dev>
References: <572500@nixpkgs.nixlore.dev> <572500.patch.95ad44edf0d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572500#discussion_r4238389523
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261010164445.I-CZINN5UtRcXjQyczRzy6T6w-pfJ_d4b7FJ_AxQryE@z>

> diff --git a/pkgs/by-name/ka/kata-runtime/package.nix b/pkgs/by-name/ka/kata-runtime/package.nix
> @@ -28,42 +31,67 @@ let
> [...]
> -    hash = "sha256-dnbzjYDKeAp0wFQcO5VK71vkf7ubVK5Lh9R9jjuro28=";
> +    hash = "sha256-afEm5lcXD4qC2Ezhx7wyZXD5pj4uLPoSnJrvFJL+7qU=";
>    };
>  
> -  sourceRoot = "${src.name}/src/runtime";
> +  # runtime-rs is a member of the Cargo workspace at the repository root,
> +  # the Makefile is driven from its own subdirectory.
> +  cargoHash = "sha256-wbMkdNZwvqjey33//iLUG7cVeO+iEexsDVmIW4gvV0o=";

`cargoHash` covers the whole workspace at the repository root (`Cargo.lock` lives there, not in `src/runtime-rs`). The hash is identical on x86_64-linux and aarch64-linux. The build itself is driven from `src/runtime-rs` (see `preBuild`).
