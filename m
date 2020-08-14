From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [discussion] shared yarnPackages.nix to reduce evaluation overhead
Date: Fri, 14 Aug 2020 07:07:53 +0000
Message-ID: <83499.c673924733@nixpkgs.nixlore.dev>
In-Reply-To: <83499@nixpkgs.nixlore.dev>
References: <83499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83499#issuecomment-673924733
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My PR for Mastodon, #78810, would add to the number of duplicated yarn and ruby bundler packages in Nixpkgs. To understand the size of the problem, I wrote a little tool that looks for automatically generated yarn and ruby packages in a directory tree and counts the duplicates (based on hashes): [happy-river/dedup](https://github.com/happy-river/dedup)
> 
> This doesn't count duplicates in the output of `node2nix`, but it could be made to do that. It doesn't print out the unique definitions it finds as Nix code, but, as I have written a function that renders a Nix parse tree as Nix code, it's not far away from being able to. So it's feasible that I could make this into a postprocessor for `yarn2nix`, `bundix` and `node2nix` that maintains shared definitions files and rewrites the individual package `yarn.nix`, `gemset.nix` and `node-packages.nix` to refer to the shared ones.
> 
> My questions are:
> 
>     * Is having a postprocessor the best approach, or should this be built into `yarn2nix`, `bundix` and `node2nix`?
> 
>     * If having a postprocessor is desirable, is Common Lisp the best language to write it in? The intersection of my language skills with the tools I could find to parse Nix meant my easiest path to get something working was to feed the output of `tree-sitter`'s command line tool to the Lisp reader, but I know that's a distinctly uncommon tooling choice.  Perhaps someone who can use `tree-sitter`'s Rust bindings should work on this.

It would be indeed hard to get people with common lisp on-board, from my head I only know @7c6f434c who is using it and is also nixpkgs committer. Usually it is a good idea to write the tooling for a specific language in the same language as you can expect people understanding the language ecosystem also understand the language. If you are looking for a decent nix parser in rust, there is https://gitlab.com/jD91mZM2/rnix which is heavily used in the nixpkgs-fmt: https://github.com/nix-community/nixpkgs-fmt

If there was a post-processor would it not need all the information of the fetcher in the first place in order to de-duplicate information? Ideally the de-duplication could happen in the original tool itself because de-duplication would already take place when retrieving this data from external sources i.e. npm. Also it would add another step people/bots have to go through when updating packages.
However most of the upstream maintainers I talked with have little motivation to make their tools scale well for the nixpkgs case and have not implemented this logic as they largely use it for their own out-of-nixpkgs packages.

I am currently not quite sure how your design for a post-processor would look like, could you maybe go a bit more into detail and than we can discuss this further?
