From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: manual fails to build on master
Date: Tue, 27 Mar 2018 04:27:32 +0000
Message-ID: <37903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37903
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Someone in IRC reported that the manual fails to build on master. I tried just now and it fails with an architecture error:

`error: a 'aarch64-linux' is required to build '/nix/store/lw85sjkph6rxj4piw00i2pnnj2436gb1-options-db.xml.drv', but I am a 'x86_64-linux'`

I'm not sure if this is supposed to not work anymore and requires building of all architectures to build the options db for the manual itself, or if this is a bug that needs fixed.

### Steps to reproduce

`git clone https://github.com/NixOS/nixpkgs --branch=master`
`nix-build -A manual nixos/release.nix`


## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.27, NixOS, 18.03.git.61ede376684 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-18.03pre130932.cc4677c36ee"`
 - nixpkgs: `/home/sam/nixpkgs/custom`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37903
