From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build texlive.luatex on latest unstable
Date: Thu, 06 Oct 2016 15:47:01 +0000
Message-ID: <19301.c252003759@nixpkgs.nixlore.dev>
In-Reply-To: <19301@nixpkgs.nixlore.dev>
References: <19301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19301#issuecomment-252003759
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Example:
```
$ nix-build -Q -E 'with import <nixpkgs> {}; texlive.combine { inherit (texlive) scheme-small luatex; }'
/nix/store/jshaxzvdi9sq1xykc3iw5qmxy64chxl7-texlive-combined-2016
$ ./result/bin/luatex --version
This is LuaTeX, Version 0.95.0 (Web2C 2016/NixOS.org)
...
```
It's a bit complicated to use texlive with nix-env or nix-shell, unless you want some sledge-hammer like `texlive.combined.scheme-full`.
