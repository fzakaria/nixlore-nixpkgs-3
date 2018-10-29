From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add generated documentation for library functions
Date: Mon, 29 Oct 2018 08:55:49 +0000
Message-ID: <49275.c433832744@nixpkgs.nixlore.dev>
In-Reply-To: <49275@nixpkgs.nixlore.dev>
References: <49275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49275#issuecomment-433832744
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What do you think about this strategy for merging:

1. split this in to two PRs: one for the .nix file updates, and one for the generated docs
2.  backport the .nix updates to 18.09
3. create a new PR for docs generation for master
4. create a new PR for docs generation for 18.09 (generated separately, I think?)

Ideally the "update generated docs" step would be a make target in the Makefile, not called by default.

Before merging the generated docs, I'd like to do a rendered display for people to look at.
