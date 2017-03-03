From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage is broken
Date: Fri, 03 Mar 2017 09:13:39 +0000
Message-ID: <23282.c283904058@nixpkgs.nixlore.dev>
In-Reply-To: <23282@nixpkgs.nixlore.dev>
References: <23282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23282#issuecomment-283904058
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also noticed the same for a new project with a new default.nix, this wasn't easy to debug.
So, after reading a bit about the new cargo options `--frozen` and `--locked`, I started using the code below.
I'd love to get comments!
```.nix
with import <nixpkgs> {};
rec {
   hello = pkgs.stdenv.mkDerivation rec {
      name = "hello";
      src = ./hello;
      buildInputs = [ pkgs.rustc pkgs.cargo pkgs.rustPlatform.rustRegistry ];
      postUnpack = ''
      mkdir -p $sourceRoot/.cargo
      cat <<EOF > $sourceRoot/.cargo/config
[source.crates-io]
replace-with = "nix-store-rust-registry"

[source.nix-store-rust-registry]
registry = "file://${pkgs.rustPlatform.rustRegistry}"
EOF
      export SSL_CERT_FILE=${cacert}/etc/ssl/certs/ca-bundle.crt
      export CARGO_HOME=$sourceRoot/.cargo
      mkdir -p $CARGO_HOME
      cd $sourceRoot
      cargo fetch --locked --verbose
      cargo clean
      cd ..
      rm -Rf $sourceRoot/.cargo/registry/index/*/.git
      find . -exec touch --date=@$SOURCE_DATE_EPOCH {} \;
      '';

      buildPhase = ''
       export CARGO_HOME=$sourceRoot/.cargo
       cargo build --frozen --release
      '';
      installPhase = ''
         install -m 755 -d $out/bin
         install -m 755 target/release/hello $out/bin
      '';
   };
}
```
