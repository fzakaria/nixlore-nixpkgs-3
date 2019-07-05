From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python: withPackages and overrides does not result in correct `passthru`
Date: Fri, 05 Jul 2019 11:13:22 +0000
Message-ID: <64334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64334
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Using `withPackages` together with `overrides` currently does not work as expected.
Overrides does not propagate to withPackages. 

### Steps to reproduce
We can demonstrate this easily in the repl:

This works exactly as expected
```
nix-repl> (python3.override { packageOverrides=(self: super: { requests="hello"; }); }).passthru.pkgs.requests  
"hello"
```

This does not:
```
nix-repl> ((python3.override { packageOverrides=(self: super: { requests="hello"; }); }).withPackages(ps: [ps.requests])).passthru.pkgs.requests
«derivation /nix/store/qfnz62wvq8xbmf6zldxqfa205rklhwmv-python3.7-requests-2.21.0.drv»
```
I would expect the second case to also evaluate to my overriden package.

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

cc @FRidh

---
GitHub: https://github.com/NixOS/nixpkgs/issues/64334
