From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/install-grub: include child configs in grub menu
Date: Sun, 02 Sep 2018 20:02:09 +0000
Message-ID: <45345.c417956083@nixpkgs.nixlore.dev>
In-Reply-To: <45345@nixpkgs.nixlore.dev>
References: <45345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45345#issuecomment-417956083
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a WIP commit, which will need review, comments and approval from other contributors since it is a bit dirty.

 * https://github.com/samueldr/nixpkgs/commit/442ab2f89a982c141e9d589ebf6834987430b0da

It uses the same semantics used in your branches, but instead of making this a major change in the tests, implements it with the fewest amount of changes, instead adding two new tests specifically testing this.

My main gripe with my rewrite is how there is a need for a leaky abstraction, due to how the machines are re-booted in the tests. This adds a locally available function (`_run_createMachine`) which handles the reboot for the additional test commands.
