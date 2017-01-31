From: "shajra" <shajra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build-support: add `strings-replace` tool
Date: Tue, 31 Jan 2017 18:05:32 +0000
Message-ID: <22323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22323
X-GitHub-Login: shajra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit introduces a tool called "strings-replace" that allow for a simple substitution of strings as as discovered by

    strings -t d "$target" | grep e "$pattern"

Because this is a substitution of a null-terminated string into a binary, there's a fail-safe to make sure the substituted string is not longer than the original string.

This is my first commit to nixpkgs, and I read through all the contributors documentation.  Hopefully I didn't miss anything, but I'm happy to make changes as recommended.

###### Motivation for this change

This is similar to `nuke-refs`, only not /nix/store specific.  When attempting to make minimal closures, sometimes various build tools end up with hardcoded references to items in /nix/store.  `nuke-refs` is nice if these references are dead references.  But sometimes, you want to move these files to another derivation and swap these new locations into the binary file.

An example of this problem is Haskell Cabal, which has a feature called "data-files".  For example, a popular Haskell monitoring library called `ekg` uses this feature to compile in references to web assets like HTML and Javascript files.

We can have Cabal/GHC statically compile binaries to reduce the size of the transitive closure dramatically.  But this doesn't help with strings compiled into the data-section of a binary.

This problem has been discussed in Gabriel439/haskell-nix#12 and NixOS/nixpkgs#4504.

Even if Cabal/GHC were fixed such that this weren't needed for `ekg`, I think this might be a useful tool to have available.  It's a sharp knife, though, so care must be exercised when using it.

###### Things done

- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [X] Linux
- [ ] Testedcompilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22323
base-commit: 73f07ecb28a6ae4ac195e351335d15717fba3511
