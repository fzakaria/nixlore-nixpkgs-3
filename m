From: "jbboehr" <jbboehr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage failures with git repos
Date: Wed, 06 Jun 2018 01:05:25 +0000
Message-ID: <41518.c394907391@nixpkgs.nixlore.dev>
In-Reply-To: <41518@nixpkgs.nixlore.dev>
References: <41518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41518#issuecomment-394907391
X-GitHub-Login: jbboehr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the meantime, I've been working around it by adding the following (for example) to my derivation:
```nix
{
  postUnpack = ''
    eval "$cargoDepsHook"
    unpackFile "$cargoDeps"
    cargoDepsCopy=$(stripHash $(basename $cargoDeps))
    chmod -R +w "$cargoDepsCopy"
    mkdir -p .cargo
    cat >.cargo/config <<-EOF
      [source.crates-io]
      registry = 'https://github.com/rust-lang/crates.io-index'
      replace-with = 'vendored-sources'

      [source."https://github.com/FauxFaux/error-chain-for-dumb-ides"]
      git = "https://github.com/FauxFaux/error-chain-for-dumb-ides"
      branch = "master"
      replace-with = "vendored-sources"

      [source.vendored-sources]
      directory = '$(pwd)/$cargoDepsCopy'
    EOF
    unset cargoDepsCopy
    export RUST_LOG=warn
  '';
}
```
