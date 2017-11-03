From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Fri, 03 Nov 2017 06:48:49 +0000
Message-ID: <31150.c341632040@nixpkgs.nixlore.dev>
In-Reply-To: <31150@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#issuecomment-341632040
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dpc, I've seen your issues on the Nest, thanks a lot for them.

In order to use mkRustCrate, you need to `cargo install` nix-generate-pkg, which translates `Cargo.lock` files to nix code that uses mkRustCrate.

Example:

```
$ nix-generate-pkg -o default.nix --src ./ Cargo.lock
```

This produces a file, `default.nix` that contains a nix function with a rust derivation as input and a number of derivations as output.
