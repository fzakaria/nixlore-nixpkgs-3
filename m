From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] docker & docker-machine-xhyve: enable darwin support
Date: Mon, 20 Nov 2017 19:13:58 +0000
Message-ID: <31737.r77885782@nixpkgs.nixlore.dev>
In-Reply-To: <31737@nixpkgs.nixlore.dev>
References: <31737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31737#pullrequestreview-77885782
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect you have `allowBroken = true;` in your config.nix that hides the meta problem on your machine. In that case you can use `--argstr config {}` or `:a import <nixpkgs> { config = {}; }` in nix-repl for testing to make sure your local config/overrides don't influence the results.
