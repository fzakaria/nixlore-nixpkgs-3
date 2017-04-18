From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Introducing mkRustCrate
Date: Tue, 18 Apr 2017 10:17:07 +0000
Message-ID: <24991.c294765335@nixpkgs.nixlore.dev>
In-Reply-To: <24991@nixpkgs.nixlore.dev>
References: <24991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24991#issuecomment-294765335
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just uploaded the generate-nix-pkg tool to crates.io: https://crates.io/crates/generate-nix-pkg

Here is an example hello, world (on this particular example, there is no difference with compiling with cargo):
```bash
cargo new hello
cd hello
echo "fn main() { println!(\"Hello, world\") }" > src/main.rs
```
Then, start a new file, hello,nix, in the same directory:
```nix
with import <nixpkgs> {};
rec {
  hello = (mkRustCrate {
    crateName = "hello";
    version = "0.1.0";
    src = ./.;
  }) pkgs.rustc;
}
```
Call `nix-build hello.nix`, and voilà! No Cargo involved, the compilation is done purely in Nix. The goal is *not* to replace cargo, though, just to allow projects using the same crates to share compilation products, and avoid recompiling hundreds of packages when deploying web services with nixops.
