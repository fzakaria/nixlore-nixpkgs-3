From: "mgttlinger" <mgttlinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Coq native_compute not working under NixOS
Date: Tue, 06 Feb 2018 10:40:37 +0000
Message-ID: <34657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34657
X-GitHub-Login: mgttlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When evaluating Coq expressions using the native executor it fails do compile. Likely due to some executable or dependency not being found at runtime. See https://github.com/coq/coq/issues/6699


### Steps to reproduce
`nix-shell -p coq --run "echo 'Eval native_compute in (1+1).' > test.v ; coqc test.v"`

## Technical details
Coq 8.7.1

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.76, NixOS, 17.09.2862.dab46ac5e2f (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(merlin): `""`
 - channels(root): `"nixos-17.09.2862.dab46ac5e2f, nixos-unstable-18.03pre123130.1bc288591ea"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34657
