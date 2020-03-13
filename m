From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustCrate: only link build deps into build script
Date: Fri, 13 Mar 2020 10:23:48 +0000
Message-ID: <82404.rc392142986@nixpkgs.nixlore.dev>
In-Reply-To: <82404.rc392128306@nixpkgs.nixlore.dev>
References: <82404@nixpkgs.nixlore.dev> <82404.rc392128306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82404#discussion_r392142986
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-crate/configure-crate.nix b/pkgs/build-support/rust/build-rust-crate/configure-crate.nix
> @@ -56,32 +56,67 @@ in ''
> [...]
> -    mv target/link.final.sorted target/link.final
> -    tr '\n' ' ' < target/link > target/link_
> +
> +  # Remove duplicate linker flags from the build dependencies.
> +  if [[ -e target/link.build ]]; then
> +    sort -u target/link.build > target/link.build.sorted
> +    mv target/link.build.sorted target/link.build
> +    tr '\n' ' ' < target/link.build > target/link.build_

Added another commit which sort the linking options in-place. I'll remove it if you don't like it ;).
