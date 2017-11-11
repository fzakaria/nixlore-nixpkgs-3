From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Sat, 11 Nov 2017 07:40:21 +0000
Message-ID: <31150.rc150377402@nixpkgs.nixlore.dev>
In-Reply-To: <31150.rc150204226@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev> <31150.rc150204226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#discussion_r150377402
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/rust-utils.nix b/pkgs/build-support/rust/rust-utils.nix
> @@ -0,0 +1,332 @@
> [...]
> +      if [ "$(ls -A target/bin)" ]; then # */
> +        mkdir -p $out/bin
> +        cp -P target/bin/* $out/bin # */
> +      fi
> +    '';
> +in
> +
> +crate: rust: stdenv.mkDerivation rec {

Done! It is actually more elegant (even though I had to modify all my projects' default.nix).
