From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ISPC devel leads to failed build
Date: Sun, 01 Oct 2017 09:22:12 +0000
Message-ID: <29979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29979
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Since this commit: https://github.com/NixOS/nixpkgs/commit/3dea1972737f5ce7b2c5461fe20370bad10aae03 my tool based on ISPC is not building anymore, see this issue I posted upstream: 
https://github.com/ispc/ispc/issues/1292

The commit explains the reason of the use of llvm 4.0 instead of 3.9, but not the reason for the use of an unreleased ISPC version. It works for me to keep the llvm 4.0 but revert to the released ispc 1.9.1 by "overrideAttrs" `version`.

## Technical details

* System: NixOS, 18.03pre115705.c8e7aab0c8 (Impala)
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: 18.03pre-git I'm using nixpkgs master (45400d65b4d7b0f1460f03b5ac3e57e458d8c538 the 1 of october 2017)
* Sandboxing enabled: build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29979
