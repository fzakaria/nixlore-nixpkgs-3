From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Simplify kernel build
Date: Wed, 16 Apr 2014 20:52:17 +0000
Message-ID: <2296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2296
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The kernel build / configuration is now unnecessarily complicated:
- There is a `generic.nix` and the oddly named `manual-config.nix`.
- The kernel config can be specified in multiple ways, namely as a string and as an attribute set. The latter doesn't appear to be used anywhere. Kernel configuration can also come from `pkgs/top-level/platforms.nix`.
- `manual-config.nix` has an "import from derivation" feature, which appears to be unused except by the NixOS `system.requiredKernelConfig` option, which is itself unused (AFAIK).

We should merge `generic.nix` and `manual-config.nix`, drop the configuration via attribute sets and `platforms.nix` (alternatively, convert the string configuration to attribute set), and drop the "import from derivation" stuff.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2296
