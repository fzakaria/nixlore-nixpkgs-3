From: "akamaus" <akamaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pytorch-0.3 with cuda and cudnn
Date: Fri, 08 Dec 2017 07:32:47 +0000
Message-ID: <32438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32438
X-GitHub-Login: akamaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Currently pytorch derivation lacks cuda support. After introducing cudatoolkit9 supporting gcc6 it became easy to add cuda-related flags.

###### Notes
Unfortunately cuda-enabled pytorch tests fail to detect driver if run by nix builder. Still they can be run manually after package installation. Just run unpackPhase and execute the script.
  
Had to provide a fixed commit fix hash for revision, without it getFetchFromGithub doesn't download required submodules.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/32438
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
