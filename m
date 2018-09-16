From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: texlive: changes trigger mass rebuilds
Date: Sun, 16 Sep 2018 12:46:54 +0000
Message-ID: <46740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46740
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Issue description

Pretty much any change to `texlive` or its packages triggers a mass rebuild (examples: #46376, #40232),  mainly because it is used to build documentation for many packages. 

This makes `texlive` difficult to maintain/bugfix as any change must go through a staging iteration.

My analysis (using `maintainers/scripts/rebuild-amount.sh`) indicates that the mass rebuild is mainly caused by `gtk-doc`, which depends on `texlive` via `dblatex`.

### How can we fix this? 

I see 2 possible solutions (of course, any fix will cause a mass rebuild :smile:):

1.  Build `gtk-doc` without `dblatex` by default, which removes the `texlive` dependency. It won't be able to generate pdf docs, but do we really need them? This is my recommendation.

2. Duplicate `texlive` as `texlive-for-docs`  and use that for `gtk-doc` and other packages generating docs. `texlive-for-docs` won't need frequent updates, it's good enough if it works.

---

cc  @vcunat @samueldr @jtojnar @pSub @veprbl @bhipple

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46740
