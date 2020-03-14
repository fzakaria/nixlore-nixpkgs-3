From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] emacs: improve setup hook
Date: Sat, 14 Mar 2020 18:59:27 +0000
Message-ID: <82604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82604
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add packages installed in a sub-directory of site-lisp, such as mu4e, to EMACSLOADPATH.

- Add ELPA packages to EMACSLOADPATH.

- Add each package only once to EMACSLOADPATH. Before, each package would typically be added twice for each transitive dependency leading to a huge variable for a package having many dependencies.

The load path problem with can be observed by running, e.g.,

```shell
nix-build --pure -E 'with import ./. {}; emacsWithPackages (epkgs: [(epkgs.trivialBuild {pname="foo";version="0";src=writeText "foo.el" "(require '"'"'ivy)";packageRequires=[epkgs.ivy];})])'
```

in a Nixpkgs clone with and without this patch applied.

Fixed #78680

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82604
base-commit: 920187c24758fb643c8f7b2585652cefaed8f4e6
