From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC] ns-3: init at 28.0
Date: Thu, 09 Nov 2017 02:45:30 +0000
Message-ID: <31346.c343030735@nixpkgs.nixlore.dev>
In-Reply-To: <31346@nixpkgs.nixlore.dev>
References: <31346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31346#issuecomment-343030735
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While building the manual I meet
```
(/nix/store/4agl46x083dpanpbsdydbzpqy1frgd66-texlive-combined-medium-2016/share
/texmf/tex/generic/babel/babel.def)))
(/nix/store/4agl46x083dpanpbsdydbzpqy1frgd66-texlive-combined-medium-2016/share
/texmf/tex/latex/psnfss/times.sty)

! LaTeX Error: File `fncychap.sty' not found.
```
which apparently belongs to
```
nix-locate fncychap.sty                                                                                           ~/nixpkgs
python36Packages.sphinx_1_2.out                  18,775 r /nix/store/1sydasckcwpwnm635mcjkm9g1r36958n-python3.6-sphinx-1.2.3/lib/python3.6/site-packages/sphinx/texinputs/fncychap.sty
(arelle.doc)                                     18,775 r /nix/store/p829jnd9jvhismkyf8b0ja0qylpcyyyp-python3.4-sphinx-1.2.3/lib/python3.4/site-packages/sphinx/texinputs/fncychap.sty
python27Packages.sphinx_1_2.out                  18,775 r /nix/store/n7cdj6jmjf5vhvq32r4v05m097hgfc1n-python2.7-sphinx-1.2.3/lib/python2.7/site-packages/sphinx/texinputs/fncychap.sty
python27Packages.gateone.out                     18,775 r /nix/store/f6k1gcn281xgw1nipqq5fc26sqrny524-python2.7-gateone-1.2-0d57c3/gateone/docs/build/latex/fncychap.sty
python27Packages.gateone.out                     18,775 r /nix/store/f6k1gcn281xgw1nipqq5fc26sqrny524-python2.7-gateone-1.2-0d57c3/lib/python2.7/site-packages/gateone/docs/build/latex/fncychap.sty
```
I wonder where the problem lies: should sphinx or ns3 export some value for latex to find teh files ? maybe the problem has already been met
