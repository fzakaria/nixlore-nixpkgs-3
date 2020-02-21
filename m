From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imag: init at 0.10.0
Date: Fri, 21 Feb 2020 13:52:09 +0000
Message-ID: <77362.rc382591147@nixpkgs.nixlore.dev>
In-Reply-To: <77362.r362620808@nixpkgs.nixlore.dev>
References: <77362@nixpkgs.nixlore.dev> <77362.r362620808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77362#discussion_r382591147
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/imag/default.nix b/pkgs/applications/office/imag/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  };
> +
> +  buildInputs = [ openssl pkg-config ]
> +      ++ lib.optional stdenv.isDarwin Security;
> +
> +  LIBCLANG_PATH = "${llvmPackages.libclang}/lib";
> +
> +  cargoPatches = [ ./cargo-lock.patch ];

@matthiasbeyer I understand the noise concern, and yet, consider:

- https://doc.rust-lang.org/cargo/guide/cargo-toml-vs-cargo-lock.html
- https://doc.rust-lang.org/cargo/faq.html#why-do-binaries-have-cargolock-in-version-control-but-not-libraries

> If you’re building an end product, which are executable like command-line tool or an application, or a system library with crate-type of `staticlib` or `cdylib`, check Cargo.lock into `git`.

Currently, because lock file is not checked in, it's impossible to replicate the exact set of dependencies that you're developing `imag` with.
