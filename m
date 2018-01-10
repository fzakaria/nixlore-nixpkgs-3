From: "mickours" <mickours@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive-scripts-2016 scripts she bang are not patched: make sandboxed build failed
Date: Wed, 10 Jan 2018 13:07:03 +0000
Message-ID: <31482.c356597088@nixpkgs.nixlore.dev>
In-Reply-To: <31482@nixpkgs.nixlore.dev>
References: <31482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31482#issuecomment-356597088
X-GitHub-Login: mickours
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, still there. You check it using grep:
```
grep -Rn "usr/bin/env" /nix/store/jix2s1zdq4r0jc4363aa2dcyz3szzi0q-texlive-scripts-2017
/nix/store/jix2s1zdq4r0jc4363aa2dcyz3szzi0q-texlive-scripts-2017/scripts/texlive/rungs.tlu:1:#!/usr/bin/env texlua
/nix/store/jix2s1zdq4r0jc4363aa2dcyz3szzi0q-texlive-scripts-2017/scripts/texlive/test-tlpdb.tlu:1:#! /usr/bin/env texlua
/nix/store/jix2s1zdq4r0jc4363aa2dcyz3szzi0q-texlive-scripts-2017/scripts/texlive/texconf.tlu:1:#! /usr/bin/env texlua
/nix/store/jix2s1zdq4r0jc4363aa2dcyz3szzi0q-texlive-scripts-2017/scripts/texlive/lua/texlive/getopt.tlu:1:#! /usr/bin/env texlua
/nix/store/jix2s1zdq4r0jc4363aa2dcyz3szzi0q-texlive-scripts-2017/scripts/texlive/lua/texlive/tlpdb.tlu:1:#! /usr/bin/env texlua
```
