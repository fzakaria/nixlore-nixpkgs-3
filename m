From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Carnix: 0.7.2 -> 0.8.10
Date: Sun, 20 May 2018 20:31:24 +0000
Message-ID: <40587.c390510139@nixpkgs.nixlore.dev>
In-Reply-To: <40587@nixpkgs.nixlore.dev>
References: <40587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40587#issuecomment-390510139
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> First of all how do we plan to maintain our crates-io.nix package set?

I don't think I'm the one who should decide. A reasonable middle ground could be to maintain it manually, with the caveat that the format might change again in the future (the features code is not yet minimal).

Another option could be to add a command to carnix, that generates the file from a list of packages and versions, with the goal of not importing tons of useless packages into nixpkgs.

Yet another way could be to generate the whole thing from crates.io and put it online somewhere. I don't have the resources (mostly in terms of time) to setup a server now that would keep importing from crates.io (or even better, from the list of packages on GitHub), but I can provide guidance to someone who would want to do that.

> Have you tested how large the full set would be?

No, but I expect it to be quite large. Many parts of the output are still quite verbose.

Another issue is, I'd like to write tests to check that we don't break any package when we change `buildRustCrate`, but I'm not sure how to write tests for nixpkgs.
