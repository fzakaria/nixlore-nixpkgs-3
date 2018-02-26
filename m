From: "fragamus" <fragamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-build -A swift BUILD FAILS
Date: Mon, 26 Feb 2018 23:51:55 +0000
Message-ID: <35689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35689
X-GitHub-Login: fragamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

/tmp/nix-build-swift-4.0.3.drv-0/src/lldb/include/lldb/Utility/TaskPool.h:122:12: error: no member named 'bind' in namespace 'std'

### Steps to reproduce

git clone git@github.com:NixOS/nixpkgs.git
cd nixpkgs
nix-build -A swift

## Technical details

The hydra build has the same problem I had, which you can see at the end of the build log:

Build log: https://hydra.nixos.org/build/69887235/nixlog/1

Last successful build: https://hydra.nixos.org/build/69575672

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35689
