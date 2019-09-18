From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: GitHub Semantic
Date: Wed, 18 Sep 2019 10:51:41 +0000
Message-ID: <63098.c532631433@nixpkgs.nixlore.dev>
In-Reply-To: <63098@nixpkgs.nixlore.dev>
References: <63098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63098#issuecomment-532631433
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthew-piziak I have a branch where I started working on this, but I lost steam:

https://github.com/cdepillabout/nixpkgs/commit/c68383502e2c29e3487b3c3aa4f6539560c3de19

I've gotten the semantic-core and semantic-python packages compiling, and some of the dependencies of the main semantic package compiling.

If you wanted to take this over, you'd just need to get packages like tree-sitter-json, tree-sitter-haskell, etc specified at the old version that semantic wants.  I bet that would basically get semantic to compile.

Then of course you'd have to clean up all the mess I've made in that branch.

If you just wanted to build semantic with nix, it might be easier to use `haskell.nix`, since it can generate a package set from the cabal solver.
