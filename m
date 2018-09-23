From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: containers-restart_networking test fails
Date: Sun, 23 Sep 2018 09:19:09 +0000
Message-ID: <47210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47210
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Reported in #47183 -- couldn't find another relevant issue.
The test stopped working after https://github.com/NixOS/nixpkgs/pull/30994 07e0c0e0a2f237639600f2a0d62f6eac748b1e6e

First failing run:
https://hydra.nixos.org/build/63112069

It appears that the veth is no longer properly associated with the bridge after reconfiguration.

### Steps to reproduce
```
nix-build '<nixpkgs/nixos/tests/containers-restart_networking.nix>'
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47210
