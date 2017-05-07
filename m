From: "KaiLemke" <KaiLemke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Corrupt fix-sweave-exit-code.patch at R
Date: Sun, 07 May 2017 02:31:05 +0000
Message-ID: <25572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25572
X-GitHub-Login: KaiLemke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Installing R fails, because fix-sweave-exit-code.patch cannot be applied:

applying patch /nix/store/wyfr6an0xj2iiwa8fkrryyzrrv5wnvnk-fix-sweave-exit-code.patch
patching file src/library/utils/R/Sweave.R
Hunk #1 FAILED at 1.
Hunk #2 FAILED at 452.
Hunk #3 FAILED at 577.
3 out of 3 hunks FAILED -- saving rejects to file src/library/utils/R/Sweave.R.rej
builder for ‘/nix/store/y6n3klamjnqnw2mx6rlia5f7829amqnb-R-3.3.3.drv’ failed with exit code 1


### Steps to reproduce

add pkgs.R to configuration.nix
nixos-rebuild test  --show-trace

## Technical details

* System: NixOS: 17.03.1098.a162c6c828 (Gorilla), stable, 64 Bit
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25572
