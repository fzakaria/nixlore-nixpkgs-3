From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Fri, 10 Nov 2017 12:21:59 +0000
Message-ID: <31150.rc150222176@nixpkgs.nixlore.dev>
In-Reply-To: <31150.rc150204226@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev> <31150.rc150204226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#discussion_r150222176
X-GitHub-Login: sjmackenzie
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

This would be useful as there are some features only available on `rustNightly`.
