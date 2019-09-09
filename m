From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos-option C++ rewrite with --all
Date: Mon, 09 Sep 2019 17:22:49 +0000
Message-ID: <68193.r285641303@nixpkgs.nixlore.dev>
In-Reply-To: <68193@nixpkgs.nixlore.dev>
References: <68193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68193#pullrequestreview-285641303
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Wow, an impressive first contribution! I love it!

I've skimmed over the source, but won't claim to have reviewed it exhaustively. With:
- the adjustments I've commented
- a review from someone else (more familiar with nix's code, ideally!)
- and an entry in the release notes,

I'd be happy to merge this. A few more questions:

- Is there any particular reason not to have this as a standalone tool that can be built from nixpkgs without going through nixos, i.e. add it to `all-packages.nix`?

- re @Ma27's suggestion — I think this approach is nicer. Evaluating individual options isn't nearly as expensive as evaluating the whole system config, and I like the ability to look at system options before building the system. That said, this would also be an excellent base for creating that dump and having both ways available!

- @ma27 re `nixops show-option` — that should be fairly easy to implement on top of this with the help of the `--config_expr` and `--option_expr` options?

We've missed the branch-off for 19.09, but I'm already excited to have this as a feature in 20.03! :blush:

Reviewed-by: lheckemann <lheckemann@users.noreply.github.com>
