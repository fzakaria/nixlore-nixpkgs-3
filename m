From: "happy-river" <happy-river@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Add Mastodon package and module
Date: Thu, 13 Aug 2020 15:10:06 +0000
Message-ID: <78810.c673535493@nixpkgs.nixlore.dev>
In-Reply-To: <78810@nixpkgs.nixlore.dev>
References: <78810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78810#issuecomment-673535493
X-GitHub-Login: happy-river
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is not this PR, the problem is that there is no deduplication of the output of `yarn2nix` and `bundix` in Nixpkgs.  Since early February, the last time this topic came up in this discussion, the 6 other packages which use `yarn2nix` (yarn2nix-moretea, riot, gitlab, codimd, prometheus and gotify) have collectively added 533 new automatically generated yarn package definitions to Nixpkgs.  About half are duplicates; my tally of duplicate yarn package definitions currently in Nixpkgs is 3,719.  This PR would add 526 new unique yarn package definitions.  

There are more users of `bundix` and fewer gem definitions, but still about half of the automatically generated ruby gem package definitions already in Nixpkgs are duplicates.

Here's my tool for counting definitions, if you would like to try it yourself: https://github.com/happy-river/dedup
