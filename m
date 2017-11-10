From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Fri, 10 Nov 2017 10:51:31 +0000
Message-ID: <31150.rc150205727@nixpkgs.nixlore.dev>
In-Reply-To: <31150.rc150204226@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev> <31150.rc150204226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#discussion_r150205727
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

I don't believe many Rust users use the default Rust from nixpkgs (of course, I might be wrong), since the overlay is much more convenient. What are the pros and cons of doing this?
