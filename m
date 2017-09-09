From: "ArtemBan" <ArtemBan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.dictd: can't install Mueller english-russian dictionary on unstable
Date: Sat, 09 Sep 2017 12:10:54 +0000
Message-ID: <29149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29149
X-GitHub-Login: ArtemBan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`dictd` with dictionary package `dictdDBs.mueller_eng2rus_pkg` [fails to install](https://pastebin.com/q0uPw6gm).

### Steps to reproduce

- Add `services.dictd = { enable = true; DBs = [pkgs.dictdDBs.mueller_eng2rus_pkg]; };` to `configuration.nix`
- `sudo nixos-rebuild switch`

## Technical details

* System: 18.03pre114421.799435b7ca (Impala)
* Nix version: nix-env (Nix) 1.11.14
* Nixpkgs version: "18.03pre114421.799435b7ca"
* Sandboxing enabled: build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29149
