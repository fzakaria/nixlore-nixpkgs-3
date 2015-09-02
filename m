From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create NixTeX
Date: Wed, 02 Sep 2015 16:51:14 +0000
Message-ID: <287.c137167643@nixpkgs.nixlore.dev>
In-Reply-To: <287@nixpkgs.nixlore.dev>
References: <287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287#issuecomment-137167643
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently I force-filter things like `metapost.bin`, leaving only the core binary package, as I don't need them and they bring quite large closures (X, cairo). Such binaries are included by upstream even into relatively basic schemes/collections. I reduced this bloat a little already by removing some of them from "collection-basic" https://github.com/vcunat/nixpkgs/blob/p/tex-space-stdenv/pkgs/tools/typesetting/tex/texlive-new/default.nix#L75, but there are others in slightly larger collections and I don't (yet) like to diverge from upstream TL too much.

``` nix
{  pkgFilter = pkg: pkg.tlType == "run"
    || pkg.pname == "core";
/*...*/ }
```
