From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: UX: unset name results in unhelpful error message
Date: Wed, 18 Dec 2019 16:22:46 +0000
Message-ID: <75881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75881
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Functions that set a derivation name should provide some manner of checking, the following error is not particularly helpful:
```
error: The path name '.drv' is invalid: it is illegal to start the name with a period. Path names are alphanumeric and can include the symbols +-._?= and must not begin with a period. Note: If '.drv' is a source file and you cannot rename it on disk, builtins.path { nam.
```
repro: `nix-shell -v --show-trace -E '(import <nixpkgs> {}).writeShellScriptBin "" "asd"'`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75881
