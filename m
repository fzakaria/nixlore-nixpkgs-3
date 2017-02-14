From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ghcWithHoogle: fix for ghcjs
Date: Tue, 14 Feb 2017 22:01:06 +0000
Message-ID: <22805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22805
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti `haskell.packages.ghcjs.ghcWithHoogle` failed because the following line:

```bash
  for docdir in ${ghc.doc}/${docLibGlob}/*; do
```

failed because `doc` is not an attribute of `ghc` when `ghc` is substituted for ghcjs.

Since this problem also exists on 16.09 it would be great if this patch can be cherry-picked on `release-16.09`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22805
base-commit: 544ac40ab3315066b3481b4a30cf571d6973a7a7
