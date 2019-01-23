From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] texlive: fix latexindent runtime
Date: Wed, 23 Jan 2019 23:30:53 +0000
Message-ID: <54518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54518
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

latexindent currently fails due to missing perlPackages dependencies

Resolves: #35537

This was tested using
```
nix-shell -p "texlive.combine { inherit (texlive) scheme-minimal latexindent; }" \
  --pure --run latexindent
```

`lib.closePropagation` is deprecated, so we shouldn't use it, probably. Normally the closure would be constructed by adding packages to `buildInputs` and dumping resulting $PERL5LIB into the wrapper. This change will become much more obtrusive if I go that way.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/54518
base-commit: e64fa0d7db26da227bb464bd700f85ecdf44552c
