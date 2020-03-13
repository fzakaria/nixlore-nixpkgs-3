From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustCrate: only link build deps into build script
Date: Fri, 13 Mar 2020 09:54:19 +0000
Message-ID: <82404.rc392128306@nixpkgs.nixlore.dev>
In-Reply-To: <82404.patch.412c72d20f06@nixpkgs.nixlore.dev>
References: <82404@nixpkgs.nixlore.dev> <82404.patch.412c72d20f06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82404#discussion_r392128306
X-GitHub-Login: andir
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

What I don't like about this is that we are using the underscored (e.g. `build_`) file name more often now. IMO that should only be used temporarily because of the invocation of sort.
