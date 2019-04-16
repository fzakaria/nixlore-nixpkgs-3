From: "HackerFoo" <HackerFoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Headers not linked from glibc-dev during buildFHSUserEnv
Date: Tue, 16 Apr 2019 21:34:09 +0000
Message-ID: <59745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59745
X-GitHub-Login: HackerFoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Headers aren't linked from e.g. /nix/store/sr4253np2gz2bpha4gn8gqlmiw604155-glibc-2.27-dev/include, so string.h and other common headers are missing from /usr/include

### Steps to reproduce

Open a nix-shell with buildFHSUserEnv and glibc in targetPkgs, notice that string.h is missing from /usr/include

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.33, NixOS, 19.09pre175916.1fc591f9a5b (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.09pre175916.1fc591f9a5b"`
 - channels(dusty): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59745
