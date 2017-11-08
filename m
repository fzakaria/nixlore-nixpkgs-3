From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Wed, 08 Nov 2017 16:26:34 +0000
Message-ID: <31150.c342871794@nixpkgs.nixlore.dev>
In-Reply-To: <31150@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#issuecomment-342871794
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Steps to try it out:
```
nix-env -iA nixos.carnix
carnix Cargo.lock --src ./. -o hello.nix
```
Then you have to call the function:
```
 nix-build -E "with import <nixpkgs> {}; (import ./hello.nix).hello_0_1_0 pkgs.rustc"
```
