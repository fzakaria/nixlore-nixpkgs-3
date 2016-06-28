From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] texlive: 2015 -> 2016
Date: Tue, 28 Jun 2016 13:08:42 +0000
Message-ID: <16391.c229043465@nixpkgs.nixlore.dev>
In-Reply-To: <16391@nixpkgs.nixlore.dev>
References: <16391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16391#issuecomment-229043465
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jokogr: xindy fixed up now. For quick building of tex-envs I use commands like:
```
$ nix-build -E 'with import ./. {}; texlive.combine { inherit (texlive) scheme-small xindy; }' -Q
$ ./result/bin/xindy -V
```
while being in the root of a nixpkgs repo checkout. You can `import <nixpkgs> {}` instead to use the default location (given by `$NIX_PATH` etc.).
