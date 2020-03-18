From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Fix evaluation of release-20.03-aarch64 jobset
Date: Wed, 18 Mar 2020 21:50:18 +0000
Message-ID: <82886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82886
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The `nixos-20.03-aarch64` jobset on hydra currently [fails to eval](https://hydra.nixos.org/jobset/nixos/release-20.03-aarch64#tabs-errors). This is because the constituents of the tested job are hardcoded to refer to the `x86_64-linux` tests, which aren't available in that jobset.

###### Proposed solution
This PR uses helper functions to only generate `tested` constituents for the available platforms. I also checked which tests are supported on aarch64, and limited everything else to `x86_64-linux`.

Variant for master: https://github.com/bennofs/nixpkgs/tree/fix-nixos-aarch64-eval-master

###### Things done

1. verify that `tested.constituents` did stay the same before and after the change: diff of the output from `nix-instantiate --eval --strict --json -A tested.constituents nixos/release-combined.nix | jq` before and after the change:
```diff
-  "nixos.iso_minimal.aarch64-linux",
-  "nixos.iso_minimal.i686-linux",
   "nixos.iso_minimal.x86_64-linux",
+  "nixos.iso_minimal.i686-linux",
+  "nixos.iso_minimal.aarch64-linux",
```

2. verify that all constituents of the `tested` job can be instantiated for `aarch64`:
 
```
#!/usr/bin/env fish
nix-instantiate --eval --strict --json -A tested.constituents --arg 'limitedSupportedSystems' '[]' --arg 'supportedSystems' '["aarch64-linux"]' nixos/release-combined.nix |
  jq -r '.[]' |
  while read attr;
      echo + instantiate $attr; 
      nix-instantiate -A $attr --arg 'limitedSupportedSystems' '[]' --arg 'supportedSystems' '["aarch64-linux"]' nixos/release-combined.nix;
  end
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82886
base-commit: 6bbdce2b15665af6310069cc4f1e667e426c4356
