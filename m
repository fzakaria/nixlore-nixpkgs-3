From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python 3's Pandas and Jupyter Notebook can't be used in an environment
Date: Mon, 13 Mar 2017 18:52:01 +0000
Message-ID: <23854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23854
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

One of those uses `html5lib_0_9999999` while the other one uses plain `html5lib`. Needless to say, they conflict.

### Steps to reproduce

1. Build this: `python3.buildEnv.override { extraLibs = with python3.libs; [ pandas notebook ]; }`;

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`) c05ac3ea1263

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23854
