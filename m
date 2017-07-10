From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell packages: attribute "webkitgtk24x" missing
Date: Mon, 10 Jul 2017 18:17:25 +0000
Message-ID: <27288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27288
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I was running `nox-review`, and it noticed that the package `haskellPackages.leksah` wouldn't build. I believe this is because it depends on `webkitgtk3`, which also won't build, with the same message:
```bash
$nix-build -A haskellPackages.leksah .
error: attribute ‘webkitgtk24x’ missing, at /home/siddharthist/code/nixpkgs/pkgs/development/haskell-modules/hackage-packages.nix:202442:10
(use ‘--show-trace’ to show detailed location information)

$ nix-build -A haskellPackages.webkitgtk3                   
error: attribute ‘webkitgtk24x’ missing, at /home/siddharthist/code/nixpkgs/pkgs/development/haskell-modules/hackage-packages.nix:202442:10
(use ‘--show-trace’ to show detailed location information)
```
@volth Might this have something to do with #26125?

### Steps to reproduce



## Technical details

* System: `17.03.1395.9b948ea439 (Gorilla)`
* Nix version: `nix-env (Nix) 1.11.11`
* Nixpkgs version: `"17.03.1395.9b948ea439"`
* Sandboxing enabled: `build-use-sandbox = true`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27288
