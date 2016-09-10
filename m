From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Does our texlive-new support htlatex?
Date: Sat, 10 Sep 2016 13:01:19 +0000
Message-ID: <18480.c246110493@nixpkgs.nixlore.dev>
In-Reply-To: <18480@nixpkgs.nixlore.dev>
References: <18480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18480#issuecomment-246110493
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti: after applying patch 20c6f5c56, I was able to:

```
$ nix-build -E 'with import ./. {}; texlive.combine { inherit (texlive) scheme-basic tex4ht ec; }' -Q
$ ./result/bin/htlatex my-simple-file.tex
$ firefox my-simple-file.html
```
