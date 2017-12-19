From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: llvm builds twice :(
Date: Tue, 19 Dec 2017 22:46:51 +0000
Message-ID: <32869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32869
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

LLVM is built twice-- once "normally", again with manpages enabled.  IIRC the goal is to avoid spurious "rebuild world" changes on Darwin.  Unfortunately this means we build every release twice?

Perhaps the manpages build should instead be some sort of "manpages-only" build? (Not sure if that's possible...)

LLVM is a bit of a heavy dependency to build twice.
I'm not sure if both full builds (all outputs of each) are downloaded when used as a dependency in nix-shell, but that'd be unfortunate too if so :).

### Steps to reproduce

1. Introduce change to LLVM requiring rebuild
2. build LLVM (nix-build -A llvm_5)
3. watch LLVM build twice

## Technical details

(I don't believe `nix-info` output will be useful, but including anyway :))

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.70, NixOS, 17.09.2430.ed3b1bc8448 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.12pre1234_67fe41a`
 - channels(will): `"allvm, unstable-18.03pre122666.afe9649210c"`
 - channels(root): `"nixos-17.09"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32869
