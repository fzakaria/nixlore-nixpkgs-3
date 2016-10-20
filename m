From: "FlorentBecker" <FlorentBecker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ocamlPackages.foo.overrideDerivation does not put new buildInputs in OCAMLPATH
Date: Thu, 20 Oct 2016 10:10:13 +0000
Message-ID: <19718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19718
X-GitHub-Login: FlorentBecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

using overrideDerivation with an ocaml package to add an (ocaml) buildInput does not add the new buildInput to OCAMLPATH. This makes adding a new ocaml dependency to an ocaml derivation tedious.
### Steps to reproduce

See attached file. Running 'nix-shell issue.nix' should not echo 'cannot find uchar'
[issue.nix.txt](https://github.com/NixOS/nixpkgs/files/541398/issue.nix.txt)
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
- Nix version: (run `nix-env --version`) nix-env (Nix) 1.11.2
- Nixpkgs version:
  $ echo `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion` `git describe --long`
  "17.03pre-git" 16.09-beta-3435-ge2bb0c5

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19718
