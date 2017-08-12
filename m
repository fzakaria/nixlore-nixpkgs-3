From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: system-config-printer wrapper broken
Date: Sat, 12 Aug 2017 02:21:40 +0000
Message-ID: <28175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28175
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

system-config-printer no longer builds on master

### Steps to reproduce

 nix-build -A system-config-printer

## Technical details

Wrappers are now checked before they're created. Likely there is a bug in the code that wants to create the wrapper. (See https://github.com/NixOS/nixpkgs/pull/24944)

* System: 17.09pre111447.a7c8f5e419
* Nix version: nix-env (Nix) 1.11.13
* Nixpkgs version: "17.09pre111447.a7c8f5e419"
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28175
