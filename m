From: "aaronlevin" <aaronlevin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to build statically linked Haskell binaries?
Date: Tue, 17 Mar 2015 17:12:23 +0000
Message-ID: <6855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6855
X-GitHub-Login: aaronlevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if this is known or not.

If I add `-static` and `-pthread` to `ld-options` in my `project.cabal` file and try to build with `nix-build` (full steps below) I will get a failure. It looks like `ld` cannot find certain libraries.
## Steps to Recreate

I've created a repository that will allow you to clone and `nix-build run.nix` to see the issue. The repository is here: https://github.com/aaronlevin/nixpkgsissue

Here is an overview of the steps:
- add the following options to the executable region of a haskell project's `project.cabal` file:
```
ld-options:
  -static
  -pthread
```
- create `project.nix`: `cabal2Nix . > project.nix`
- create run.nix:
```
# run.nix

with (import <nixpkgs> {});
haskellPackages.callPackage (import ./project.nix) {}
```
- `nix-build run.nix`

One should see errors similar to this output: http://lpaste.net/126997 and the build will fail.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6855
