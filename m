From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Mon, 06 May 2019 11:52:56 +0000
Message-ID: <60788.c489593695@nixpkgs.nixlore.dev>
In-Reply-To: <60788@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#issuecomment-489593695
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> I don't know of a good way to add yarn2nix without forking the code base. When we had it in the tree it started diverging quickly with both sides receiving patches. Before adding it back we need to decide on how to resolve that issue. A few possibilities:
> 
> 1. Add yarn2nix as a git submodule to nixpkgs, probably doesn't work with hydra
> 2. Use `git substree` to keep yarn2nix in sync. This needs a bit of a wrapper scripts action.
> 3. Archive upstream, declare nixpkgs to hold the canonical version.
> 4. ?

I agree it has to be discussed and well-thought-through. 
Of the solutions you suggested, I prefer 3., but I have another idea:

Actually yarn2nix can be split into two parts, similar to bundix and bundlerEnv. 
- One part is responsible for generating the nix expression and is maintained in a seperate repository. This command line tool can be provided in nixpkgs just like all other tools with fetchFromGitHub. 
- The other part contains everything for building a node_modules folder from the generated nix expression and is kept in nixpkgs.
