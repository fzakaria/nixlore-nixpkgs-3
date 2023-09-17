From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to add further targets to rustc?
Date: Sun, 17 Sep 2023 16:34:12 +0000
Message-ID: <70238.c1722514565@nixpkgs.nixlore.dev>
In-Reply-To: <70238@nixpkgs.nixlore.dev>
References: <70238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70238#issuecomment-1722514565
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I resolved the above `AtomicUsize` error by changing

```nix
pkgsCross = import nixpkgs {
            inherit system;
            crossSystem =
              nixpkgs.lib.systems.examples.riscv32-embedded
              // {
                rustc.config = "riscv32imc-unknown-none-elf";
              };
          };
```

to

```nix
pkgsCross = import nixpkgs {
            inherit system;
            crossSystem = {
              inherit system;
              rustc.config = "riscv32imc-unknown-none-elf";
            };
          }
```
