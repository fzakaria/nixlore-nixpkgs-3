From: "happy-river" <happy-river@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [discussion] shared yarnPackages.nix to reduce evaluation overhead
Date: Thu, 13 Aug 2020 17:48:13 +0000
Message-ID: <83499.c673619734@nixpkgs.nixlore.dev>
In-Reply-To: <83499@nixpkgs.nixlore.dev>
References: <83499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83499#issuecomment-673619734
X-GitHub-Login: happy-river
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My PR for Mastodon, #78810, would add to the number of duplicated yarn and ruby bundler packages in Nixpkgs.  To understand the size of the problem, I wrote a little tool that looks for automatically generated yarn and ruby packages in a directory tree and counts the duplicates (based on hashes): https://github.com/happy-river/dedup

This doesn't count duplicates in the output of `node2nix`, but it could be made to do that.  It doesn't print out the unique definitions it finds as Nix code, but, as I have written a function that renders a Nix parse tree as Nix code, it's not far away from being able to.  So it's feasible that I could make this into a postprocessor for `yarn2nix`, `bundix` and `node2nix` that maintains shared definitions files and rewrites the individual package `yarn.nix`, `gemset.nix` and `node-packages.nix` to refer to the shared ones.

My questions are:

- Is having a postprocessor the best approach, or should this be built into `yarn2nix`, `bundix` and `node2nix`? 
- If having a postprocessor is desirable, is Common Lisp the best language to write it in? The intersection of my language skills with the tools I could find to parse Nix meant my easiest path to get something working was to feed the output of `tree-sitter`'s command line tool to the Lisp reader, but I know that's a distinctly uncommon tooling choice.  Perhaps someone who can use `tree-sitter`'s Rust bindings should work on this.
