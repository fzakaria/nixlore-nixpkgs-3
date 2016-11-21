From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riak-cs: add to nixpkgs
Date: Mon, 21 Nov 2016 03:48:23 +0000
Message-ID: <20129.c261836013@nixpkgs.nixlore.dev>
In-Reply-To: <20129@nixpkgs.nixlore.dev>
References: <20129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20129#issuecomment-261836013
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 it looks like Travis is failing pull requests because of something to do with riak_cs. [Here's an example](https://travis-ci.org/NixOS/nixpkgs/jobs/177536863) from #20593.

The particular error is `Package ‘riak_cs-2.1.1’ in ‘/home/travis/build/NixOS/nixpkgs/pkgs/servers/nosql/riak-cs/2.1.1.nix:62’ is not supported on ‘i686-linux’, refusing to evaluate.`

Sorry to make more work for you, but could you try to figure out why this is happening?

I'm going to go ahead and revert this since it's making Travis angry; please push again once you've got it working. If I'm mistaken about this somehow, then my apologies; please revert my revert in that case :-)

I suppose you can reproduce the build error by running the command in the Travis log on an i686 machine: `./maintainers/scripts/travis-nox-review-pr.sh nixpkgs-verify nixpkgs-manual nixpkgs-tarball`
