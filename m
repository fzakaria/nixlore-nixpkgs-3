From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell: prefetch data for tensorflow-mnist-input-data
Date: Tue, 04 Sep 2018 09:22:23 +0000
Message-ID: <46029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46029
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
One haskell package tries to download from a file which breaks in sandboxed mode.


### Steps to reproduce
run `nix-shell -p 'haskellPackages.ghcWithPackages (p: with p; [ tensorflow-mnist-input-data ])'`

curl http://yann.lecun.com/exdb/mnist/train-images-idx3-ubyte.gz -o test is fine. 

## Technical details

nixos-unstable 083220867c71443b0473374e8abe871cecb8b7d9

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46029
