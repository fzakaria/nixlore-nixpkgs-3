From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: new emacsWrapper breaks existing emacsWithPackages expressions
Date: Fri, 19 Aug 2016 20:03:34 +0000
Message-ID: <17853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17853
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In my config.nix, I've been using the following expressions for a while:

```
{
  packageOverrides = super: let self = super.pkgs; in rec {
    ...
    emacsPackageSet = super.emacsPackagesNg.override (super: self: (with self; {
      htmlize = melpaPackages.htmlize;
      org-plus-contrib = orgPackages.org-plus-contrib;
      undo-tree = elpaPackages.undo-tree;
    }));
    emacsTools = emacsPackageSet.emacsWithPackages (super: (with super;
    [
      ace-link
      org-plus-contrib
      ...
    ]));
    ...
}
```

The new `emacsWrapper` introduced in da68127 breaks these expressions in a fairly opaque way:

```
error: while evaluating the attribute ‘pkgs’ of the derivation ‘everything’ at /home/mdorman/src/nixpkgs/pkgs/build-support/trivial-builders.nix:10:14:
cannot convert a function to JSON
```

I don't actually mind adapting, but 1) the change description specifically implies that it should maintain compatibility, and 2) there's no guidance as to what should be changed.

@ttuegel @matthewbauer maybe some guidance?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17853
