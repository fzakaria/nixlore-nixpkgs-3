From: "winksaville" <winksaville@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Aliases are missing for llvm and clang 3.9.0
Date: Wed, 14 Sep 2016 18:07:44 +0000
Message-ID: <18597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18597
X-GitHub-Login: winksaville
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Aliases llvm_39 and clang_39 are missing from pkgs/top-level/all-packages.nix
### Steps to reproduce

[wink@vps1:~]$ nix-channel --list
nixos-small https://nixos.org/channels/nixos-unstable-small

[wink@vps1:~]$ nix-env -qaP clang-wrapper
nixos-small.clangSelf  clang-wrapper-3.4.2
nixos-small.clang_34   clang-wrapper-3.4.2
nixos-small.clang_35   clang-wrapper-3.5.2
nixos-small.clang_36   clang-wrapper-3.6.2
nixos-small.clang      clang-wrapper-3.7.1
nixos-small.clang_38   clang-wrapper-3.8.0

[wink@vps1:~]$ nix-env -qaP llvm
nixos-small.llvm_34  llvm-3.4.2
nixos-small.llvm_35  llvm-3.5.2
nixos-small.llvm_36  llvm-3.6.2
nixos-small.llvm     llvm-3.7.1
nixos-small.llvm_38  llvm-3.8.0
## Technical details
- Channel: (nixos-small https://nixos.org/channels/nixos-unstable-small)
- System: (NixOS: 16.03.1299.a8e0739)
- Nix version: (nix-env (Nix) 1.11.2)
- Nixpkgs version: (7.03pre-git)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18597
