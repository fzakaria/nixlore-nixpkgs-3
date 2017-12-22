From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: 2016 -> 2017
Date: Fri, 22 Dec 2017 22:43:02 +0000
Message-ID: <30332.c353685952@nixpkgs.nixlore.dev>
In-Reply-To: <30332@nixpkgs.nixlore.dev>
References: <30332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30332#issuecomment-353685952
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this pull request broke the stable branch of nix.
```
$ git clone https://github.com/nixos/nix --branch 1.11-maintenance && cd nix
# Checkout the nixpkgs commit before this PR was merged
$ cd ~/src/nixpkgs && git checkout 2d3700edee4f1e0835ad4eb983b9fd8b44420044 && cd -
$ nix-build -I nixpkgs=$HOME/src/nixpkgs release.nix -A tarball
<success>

# Checkout nixpkgs with this commit merged, then
$ nix-build -I nixpkgs=$HOME/src/nixpkgs release.nix -A tarball
Build stdin.pdf
pdflatex failed
/nix/store/mxn366y3qhg17j10wvsblaz2pix113v9-dblatex-0.3.7/share/dblatex/latex/style/dbk_table.sty:32: Use of \@xmultirow doesn't match its definition.
/nix/store/mxn366y3qhg17j10wvsblaz2pix113v9-dblatex-0.3.7/share/dblatex/latex/style/dbk_table.sty:32: leading text: \expandafter{\@xmultirow{
/nix/store/mxn366y3qhg17j10wvsblaz2pix113v9-dblatex-0.3.7/share/dblatex/latex/style/dbk_table.sty:32: Missing \begin{document}.
/nix/store/mxn366y3qhg17j10wvsblaz2pix113v9-dblatex-0.3.7/share/dblatex/latex/style/dbk_table.sty:32: leading text: \expandafter{\@xmultirow{#1}[
/nix/store/mxn366y3qhg17j10wvsblaz2pix113v9-dblatex-0.3.7/share/dblatex/latex/style/dbk_table.sty:32: You can't use `macro parameter character #' in horizonta.
/nix/store/mxn366y3qhg17j10wvsblaz2pix113v9-dblatex-0.3.7/share/dblatex/latex/style/dbk_table.sty:32: leading text: \expandafter{\@xmultirow{#1}[#
/nix/store/mxn366y3qhg17j10wvsblaz2pix113v9-dblatex-0.3.7/share/dblatex/latex/style/dbk_table.sty:32: You can't use `macro parameter character #' in horizonta.
/nix/store/mxn366y3qhg17j10wvsblaz2pix113v9-dblatex-0.3.7/share/dblatex/latex/style/dbk_table.sty:32: leading text: \expandafter{\@xmultirow{#1}[#2]{#
/nix/store/mxn366y3qhg17j10wvsblaz2pix113v9-dblatex-0.3.7/share/dblatex/latex/style/dbk_table.sty:32: You can't use `macro parameter character #' in horizonta.
/nix/store/mxn366y3qhg17j10wvsblaz2pix113v9-dblatex-0.3.7/share/dblatex/latex/style/dbk_table.sty:32: leading text: \expandafter{\@xmultirow{#1}[#2]{#3}[#
/nix/store/mxn366y3qhg17j10wvsblaz2pix113v9-dblatex-0.3.7/share/dblatex/latex/style/dbk_table.sty:32: You can't use `macro parameter character #' in horizonta.
/nix/store/mxn366y3qhg17j10wvsblaz2pix113v9-dblatex-0.3.7/share/dblatex/latex/style/dbk_table.sty:32: leading text: \expandafter{\@xmultirow{#1}[#2]{#3}[#4]{#
/nix/store/mxn366y3qhg17j10wvsblaz2pix113v9-dblatex-0.3.7/share/dblatex/latex/style/dbk_table.sty:32: Too many }'s.
/nix/store/mxn366y3qhg17j10wvsblaz2pix113v9-dblatex-0.3.7/share/dblatex/latex/style/dbk_table.sty:32: leading text: \expandafter{\@xmultirow{#1}[#2]{#3}[#4]{#}
Unexpected error occured
Error: pdflatex compilation failed
Missing character &#x251c;
Missing character &#x2500;
Missing character &#x2500;
Missing character &#x2502;
Missing character &#x251c;
Missing character &#x2500;
Missing character &#x2500;
Missing character &#x2502;
Missing character &#x2502;
Missing character &#x2502;
Missing character &#x2502;
Missing character &#x2502;
Missing character &#x2502;
make: *** [doc/manual/local.mk:83: doc/manual/manual.pdf] Error 1
build time elapsed:  0m0.209s 0m0.081s 1m13.234s 0m1.561s
builder for '/nix/store/9mlmbz7l16agz5ydkkviygwyy9mzg3mn-nix-tarball-1.11.17pre1234_abcdef.drv' failed with exit code 2
```
It looks like the master branch's docs still build, though.  Anyone seen this error before or know enough about latex to have a hunch how to patch a fix for it in the stable nix manual?
