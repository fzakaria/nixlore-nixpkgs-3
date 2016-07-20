From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysdig: 0.10.0 -> 0.11.0
Date: Wed, 20 Jul 2016 16:21:41 +0000
Message-ID: <17124.c234001576@nixpkgs.nixlore.dev>
In-Reply-To: <17124@nixpkgs.nixlore.dev>
References: <17124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17124#issuecomment-234001576
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I didn't take that into account sorry ;)

What would be the best way to fix this?  The problem is that we can't use nixpkgs' `jq` because sysdig relies on it's own version with some headers which aren't installed with standard `jq`.  Adding a separate package for `sysdig jq` is not a solution.  Can I somehow specify to download it in the nix expression?
