From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wine fails to execute 64bit binaries
Date: Tue, 22 Aug 2017 22:53:09 +0000
Message-ID: <28486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28486
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

https://gist.github.com/bendlas/5c650de337ce464402d3445ff77e8e66

It seems, that wine has a problem to `execve` into wine64. Maybe removing the wrapper script for wine64 can help. This should be called via wine anyway.

### Steps to reproduce

see description, I used this binary: http://www.chip.de/downloads/Notepad2-64-Bit_48895401.html

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28486
