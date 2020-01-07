From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRustCrate: add `buildTests` flag to tell rustc to build tests instead of binaries
Date: Tue, 07 Jan 2020 10:58:20 +0000
Message-ID: <76820.rc363695601@nixpkgs.nixlore.dev>
In-Reply-To: <76820.rc363019500@nixpkgs.nixlore.dev>
References: <76820@nixpkgs.nixlore.dev> <76820.rc363019500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76820#discussion_r363695601
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-crate/install-crate.nix b/pkgs/build-support/rust/build-rust-crate/install-crate.nix
> @@ -28,5 +29,23 @@ crateName: metadata:
> [...]
> +    find target/bin/ -type f -executable -exec cp {} $out/tests \;
> +  fi
> +  if [ -e target/lib ]; then
> +    find target/lib/ -type f \! -name '*.rlib' \
> +      -a \! -name '*${stdenv.hostPlatform.extensions.sharedLibrary}' \
> +      -a \! -name '*.d' \
> +      -executable \
> +      -exec cp {} $out/tests \;

Fixed
