From: "MrSorcus" <MrSorcus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to build package with dependency, which is not in nixpkgs.
Date: Thu, 09 Nov 2017 21:57:57 +0000
Message-ID: <31456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31456
X-GitHub-Login: MrSorcus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Dependency nix file - https://gist.github.com/MrSorcus/29012dde638ad7ad790f0eee05cf2635

Insert it in configuration.nix:
```Nix
environment.systemPackages = [
  (import ./example_pkg.nix)
];
```
Package nix file - https://gist.github.com/MrSorcus/1a172342cdb3df5aa11354e047b5b92c

But `nix-shell` tells me about undefined variable.
```
error: undefined variable ‘example_pkg’ at ./src/default.nix:10:3
(use ‘--show-trace’ to show detailed location information)
```
Replacement `example_pkg` to `import ./example_pkg.nix` does not change anything.
How can i add/linking package (my_package) with dependency (example_pkg)?

**P.S. To some extent, Nixos does not simplify, but complicates.**

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31456
