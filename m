From: "matthiaskrgr" <matthiaskrgr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-cache: init at 0.3.4
Date: Fri, 21 Feb 2020 14:41:38 +0000
Message-ID: <77310.rc382617293@nixpkgs.nixlore.dev>
In-Reply-To: <77310.rc382602843@nixpkgs.nixlore.dev>
References: <77310@nixpkgs.nixlore.dev> <77310.rc382602843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77310#discussion_r382617293
X-GitHub-Login: matthiaskrgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-cache/default.nix b/pkgs/development/tools/rust/cargo-cache/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  buildInputs = lib.optional stdenv.isDarwin libiconv;
> +
> +  checkPhase = ''
> +    cargo test -- \
> +      --skip CargoCachePaths \
> +      --skip alternative_registry_works \
> +      --skip cargo_new_and_run_local

Hi, yes, a couple of the cargo-cache tests require internet because I download crates/registry indices or initialize a new `$CARGO_HOME` at test-runtime.
