From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustCrate: only link build deps into build script
Date: Fri, 13 Mar 2020 10:17:59 +0000
Message-ID: <82404.rc392140085@nixpkgs.nixlore.dev>
In-Reply-To: <82404.rc392128306@nixpkgs.nixlore.dev>
References: <82404@nixpkgs.nixlore.dev> <82404.rc392128306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82404#discussion_r392140085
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

I'll tack on another commit, because the temporary files are not necessary at all. It seems that GNU sort support in-place sorts. From the info page:

> Write output to output-file instead of standard output. Normally, sort reads all input before opening output-file, so you can sort a file in place by using commands like sort -o F F and cat F | sort -o F.
