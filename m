From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python packages that are broken via 'disabled/unsupportedPython' do not respect 'config.allowBroken'
Date: Sat, 26 Dec 2026 15:53:01 +0000
Message-ID: <607684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607684
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding the following to `pkgs/test/problems/cases/allow-broken-python/default.nix`:

```
{ nixpkgs }:
let
  pkgs = import nixpkgs {
    system = "x86_64-linux";
    overlays = [ ];
    config = {
      allowBroken = true;
    };
  };
  pythonPackages = pkgs.python314Packages;
in
pythonPackages.buildPythonPackage {
  pname = "a";
  version = "0";
  pyproject = true;
  disabled = pythonPackages.pythonOlder "3.15"; # eval refused, although allowBroken = true; and kind is "broken"
  # meta.broken = true; # this does "work", e.g. eval succeeds because allowBroken = true;
}
```

This new test `nix-build -A tests.problems.allow-broken-python` fails, while I would expect it to pass because `disabled` -> `meta.problems` -> `meta.broken` and I allow that.
I don't think this is reasonable behaviour, now I have to whitelist a bunch of packages when doing a large nixpkgs eval?

@andir is this another edge case or is this intended?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/607684
