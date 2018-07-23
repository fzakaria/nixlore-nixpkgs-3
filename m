From: "ariutta" <ariutta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Errors with hashes for Node packages
Date: Mon, 23 Jul 2018 08:32:08 +0000
Message-ID: <44002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44002
X-GitHub-Login: ariutta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Errors with hashes for Node packages:

> error: while evaluating the attribute ‘src’ of the derivation ‘node-node2nix-1.6.0’ at /nix/store/isv56cmyf2v2y3r89mpsr3yklr4kyhgr-stable-18.03.132915.d6c6c7fcec6/stable/pkgs/stdenv/generic/make-derivation.nix:148:11:
hash ‘MJY6SsQH3pN59R9N3nMz/L8BsbQ0DlvSF38mgg1fwfwgnaJ+y600s3Nd0vZ+cnETUH+4OPETc4QohflccjPUYw==’ has wrong length for hash type ‘sha512’

This applies to `https://nixos.org/channels/nixos-18.03` but not to `https://nixos.org/channels/nixos-17.09`. It may apply to `https://nixos.org/channels/nixpkgs-unstable`.

### Steps to reproduce

Install a Node package like `node-node2nix-1.6.0` using channel `https://nixos.org/channels/nixos-18.03`. I also got this error for `eslint` and `prettier`.

## Technical details

`nix-shell -p nix-info --run "nix-info -m"` yields:

> - system: `"x86_64-darwin"`
> - host os: `Darwin 16.7.0, macOS 10.12.6`
> - multi-user?: `yes`
> - sandbox: `no`
> - version: `nix-env (Nix) 1.11.16`
> - channels(andersriutta): `"stable-18.03.132915.d6c6c7fcec6, nixpkgs-18.09pre146471.d7d31fea7e7, unstable-18.09pre146471.d7d31fea7e7, nixos-17.09.3263.9e1d8b74706"`
> - channels(root): `"nixpkgs-18.03pre122585.b212125b541"`
> - nixpkgs: `/Users/andersriutta/.nix-defexpr/channels/nixpkgs`

ping @svanderburg

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44002
