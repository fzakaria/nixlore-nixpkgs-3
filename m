From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gecode_3: use bash to run "configure", fix error
Date: Thu, 01 Mar 2018 15:25:57 +0000
Message-ID: <36171.c369627167@nixpkgs.nixlore.dev>
In-Reply-To: <36171@nixpkgs.nixlore.dev>
References: <36171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36171#issuecomment-369627167
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36171&attempt_id=948bd49e-8334-4d8b-ba2f-0faad6ec5bab)

Partial log (click to expand)
```
mkdir -p /nix/store/7akqw8r50x96l6s1vp3gqiky34yqwcm6-gecode-3.7.3/bin; \
for_exampleexe="examples/alpha examples/bacp examples/bibd examples/donald examples/efpa examples/eq20 examples/golomb-ruler examples/graph-color examples/grocery examples/ind-set examples/magic-sequence examples/magic-square examples/money examples/ortho-latin examples/partition examples/photo examples/queens examples/sudoku examples/kakuro examples/nonogram examples/pentominoes examples/crowded-chess examples/black-hole examples/minesweeper examples/domino examples/steel-mill examples/sports-league examples/all-interval examples/langford-number examples/warehouses examples/radiotherapy examples/word-square examples/crossword examples/open-shop examples/car-sequencing examples/sat examples/bin-packing examples/knights examples/tsp examples/perfect-square examples/schurs-lemma examples/dominating-queens examples/crew examples/golf examples/hamming examples/steiner examples/queen-armies" ; \
for f in $for_exampleexe; do cp $f /nix/store/7akqw8r50x96l6s1vp3gqiky34yqwcm6-gecode-3.7.3/bin; done \

post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/7akqw8r50x96l6s1vp3gqiky34yqwcm6-gecode-3.7.3/lib  /nix/store/7akqw8r50x96l6s1vp3gqiky34yqwcm6-gecode-3.7.3/bin
patching script interpreter paths in /nix/store/7akqw8r50x96l6s1vp3gqiky34yqwcm6-gecode-3.7.3
/nix/store/7akqw8r50x96l6s1vp3gqiky34yqwcm6-gecode-3.7.3/bin/mzn-gecode: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/7akqw8r50x96l6s1vp3gqiky34yqwcm6-gecode-3.7.3
```
