From: "kristoff3r" <kristoff3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypandoc: 1.2.0 -> 1.3.3
Date: Tue, 14 Feb 2017 13:35:42 +0000
Message-ID: <22782.c279708331@nixpkgs.nixlore.dev>
In-Reply-To: <22782@nixpkgs.nixlore.dev>
References: <22782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22782#issuecomment-279708331
X-GitHub-Login: kristoff3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test failure in Travis is weird. When I run

`nix-shell -p pandoc haskellPackages.pandoc-citeproc texlive.combined.scheme-small python35 -I nixpkgs=/home/kris/git/nixpkgs --run "./tests.py"`

or

`nix-shell -p python35Packages.pypandoc -I nixpkgs=https://github.com/kristoff3r/nixpkgs/tree/fix/pypandoc.tar.gz`

it works, but not when I run

`nix-shell -p python35Packages.pypandoc -I nixpkgs=/home/kris/git/nixpkgs`

The only difference I have found is that a variable has type <class 'bytes'> when it fails, but type <class 'str'> when it succeeds. Any ideas?
