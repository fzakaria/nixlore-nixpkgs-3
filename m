From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustCrate: only link build deps into build script
Date: Fri, 13 Mar 2020 10:15:51 +0000
Message-ID: <82404.rc392139019@nixpkgs.nixlore.dev>
In-Reply-To: <82404.rc392128306@nixpkgs.nixlore.dev>
References: <82404@nixpkgs.nixlore.dev> <82404.rc392128306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82404#discussion_r392139019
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

Agreed, it's pretty pointless here, even more because `link.build` is only use in this phase. I have removed `tr` completely here and replaced
```
EXTRA_BUILD_FLAGS="$EXTRA_BUILD_FLAGS $(cat target/link.build)"
```
by
```
EXTRA_BUILD_FLAGS="$EXTRA_BUILD_FLAGS $(tr '\n' ' ' < target/link.build)"
 ```
below.
