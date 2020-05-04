From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: shellFor with callCabal2nix puts all the package's src into the store instead of just package.yaml
Date: Mon, 04 May 2020 13:21:10 +0000
Message-ID: <86775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86775
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

`haskellPackages.shellFor`'s dependency on 'input.outPath' causes the whole
source to be put into the store, when just `package.yaml` would do for
`callCabal2Nix`.

**To Reproduce**
Steps to reproduce the behavior:
1. Enter a nix-shell for a package whose description is built using
   callCabal2nix (https://github.com/expipiplus1/vulkan for example)
2. Observe that the whole directory is put into the store, if you're lucky
   you'll get a message 'warning: dumping very large path (> 256 MiB); this may run out of memory'
3. Change nixpkgs thusly

    ``` diff
    diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
    index 9ba25e09db9..1e7c7d6dfff 100644
    --- a/pkgs/development/haskell-modules/make-package-set.nix
    +++ b/pkgs/development/haskell-modules/make-package-set.nix
    @@ -298,8 +298,7 @@ in package-set { inherit pkgs stdenv callPackage; } self // {
                 # If `packages = [ a b ]` and `a` depends on `b`, don't build `b`,
                 # because cabal will end up ignoring that built version, assuming
                 # new-style commands.
    -            combinedPackages = pkgs.lib.filter
    -              (input: pkgs.lib.all (p: input.outPath or null != p.outPath) selected);
    +            combinedPackages = x: x;
    ```

4. Enter the shell again, observing that only 'package.yaml' is put into the store

**Expected behavior**

I would expect that entering a shell for a package wouldn't need to put all the source (sometimes including build artifacts and all of .git if there's no filter) into the store.

**Notify maintainers**

- @jmininger who I think made this change.
- @peti for being a Haskell/Nix wiz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86775
