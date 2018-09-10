From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc 2.27 breaks locale support
Date: Mon, 10 Sep 2018 10:41:43 +0000
Message-ID: <38991.c419869335@nixpkgs.nixlore.dev>
In-Reply-To: <38991@nixpkgs.nixlore.dev>
References: <38991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38991#issuecomment-419869335
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW adding this to an attrset in `~/.nixpkgs/config.nix` worked: `glibc = { locales = true; };`
As mentioned though, you end up forking the world and so having to rebuild everything. Which yeah, it isn't very plausible to double the hydra builds just for this bug.

It _does_ seem like the perfect use case for https://github.com/NixOS/nixpkgs/pull/10851 or a similar system for substituting security updates though, so maybe one day...
