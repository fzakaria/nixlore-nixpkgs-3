From: "sgraf812" <sgraf812@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flex does not install libfl.{a,so}
Date: Tue, 22 May 2018 11:15:51 +0000
Message-ID: <40918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40918
X-GitHub-Login: sgraf812
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Installing the `flex` package makes available the `flex` binary, but not the libraries that you are required to link with, e.g. `libfl.{a,so}`. 

### Steps to reproduce

1. `$ echo "%%" > repro.l`
1. `$ flex repro.l` 
1. `$ cc lex.yy.c -lfl`

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-20-generic, Ubuntu, 18.04 LTS (Bionic Beaver)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(sgraf): `"nixpkgs-18.09pre140702.c68996f147a"`
 - nixpkgs: `/afs/info.uni-karlsruhe.de/user/sgraf/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40918
