From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildEnv fails when there's only one package and `pathsToLink` is specified
Date: Wed, 06 Jul 2016 00:14:18 +0000
Message-ID: <16741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16741
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When there's only one package (or possibly several but with only one containing specified paths) and non-trivial `pathsToLink` is specified, `buildEnv` builds an empty tree.
### Steps to reproduce
1. Build this Nix expression:
```
buildEnv {
  name = "test";
  paths = [ hello ];
  pathsToLink = [ "/share" ];
}
```
1. Observe results.
## Technical details
- Nix version: (run `nix-env --version`) `nix-env (Nix) 1.12pre4523_3b81b26`
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`) `16.09.git.469c37c` (master)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16741
