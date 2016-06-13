From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: inline-c-cpp fails to build on OS X (missing stdc++)
Date: Mon, 13 Jun 2016 18:48:21 +0000
Message-ID: <16213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16213
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`haskellPackages.inline-c-cpp` fails to build on OS X.
### Steps to reproduce

```
nix-build -A haskellPackages.inline-c-cpp ~/.nix-defexpr/channels/nixpkgs
...
Setup: Missing dependency on a foreign library:
* Missing C library: stdc++
```

This seems similar to: https://github.com/NixOS/nix/issues/872.
## Technical details
- System: nixpkgs-unstable on x86_64-darwin.
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09pre83147.df89584

Pinging @peti.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16213
