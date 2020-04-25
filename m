From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httplz: 1.8.0 -> 1.9.2
Date: Sat, 25 Apr 2020 19:31:04 +0000
Message-ID: <85988.rc415128019@nixpkgs.nixlore.dev>
In-Reply-To: <85988.patch.6478e659da10@nixpkgs.nixlore.dev>
References: <85988@nixpkgs.nixlore.dev> <85988.patch.6478e659da10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85988#discussion_r415128019
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/httplz/default.nix b/pkgs/tools/networking/httplz/default.nix
> @@ -19,7 +19,7 @@ rustPlatform.buildRustPackage rec {
>  
>    cargoBuildFlags = [ "--bin httplz" ];
>    cargoPatches = [ ./cargo-lock.patch ];

If you can, it'd be nice to ask upstream to start checking in the cargo.lock with their releases (or send them a pull request that does this), as this is recommended best practice from the Cargo Book:
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/rust.section.md#compiling-rust-applications-with-cargo

Then we could drop this ugly patch entirely.

Moreover, it'd let the `nixpkgs-update` bot generate and send PRs to do this automatically.
