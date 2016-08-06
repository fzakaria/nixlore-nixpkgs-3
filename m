From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Where is latexmk?
Date: Sat, 06 Aug 2016 18:23:23 +0000
Message-ID: <17550.c238037874@nixpkgs.nixlore.dev>
In-Reply-To: <17550@nixpkgs.nixlore.dev>
References: <17550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17550#issuecomment-238037874
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chris-martin: what did you try?

```
$ nix-build -E 'with import ./. {}; texlive.combine { inherit (texlive) scheme-basic latexmk; }' -Q
$ ls -l ./result/bin/latexmk
-r-xr-xr-x 1 root root 555 Jan  1  1970 ./result/bin/latexmk
```
