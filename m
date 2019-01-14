From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libreoffice-fresh: doesn't build on master
Date: Mon, 14 Jan 2019 03:35:27 +0000
Message-ID: <53921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53921
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Per issue title libreoffice-fresh doesn't build on master - https://hydra.nixos.org/build/87254766/nixlog/1. As far as I can tell this is due to upstream incompatibility with newer poppler. Upstream master appears to contain fixes for poppler up to 0.72 but not 0.73. Those don't apply cleanly to 6.1.4.2 (latest upstream release AFAICT).

### Steps to reproduce

```
$ nix-build -A libreoffice-fresh
```

## Technical details

Nixpkgs master.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53921
