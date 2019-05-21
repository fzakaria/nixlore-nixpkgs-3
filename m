From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchgit: fetchSubmodules is not recursive
Date: Tue, 21 May 2019 17:57:36 +0000
Message-ID: <61820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61820
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I'm trying to build Pytorch 1.1, which has a git submodule FBGEMM which in turn has a git submodule asmjit.

It'd be great for this to be fixed, or a new option `recursizeFetchSubmodules` added.


### Steps to reproduce
```
nix-prefetch-git --fetch-submodules https://github.com/pytorch/pytorch
```
Note that https://gist.github.com/tbenst/fdf9426d7d6aadd7c1b59e010ebe423e#file-pytorch-fetchgit-L196 does not download asmjit

## Technical details
Effectively, we want the equivalent of `git submodule update --init --recursive` or `git submodule foreach --recursive git submodule update --init` or simply `git clone --recurse-submodules https://github.com/pytorch/pytorch.git`

Edit: better description

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61820
