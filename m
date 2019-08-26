From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Mon, 26 Aug 2019 23:31:13 +0000
Message-ID: <60788.c525072710@nixpkgs.nixlore.dev>
In-Reply-To: <60788@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#issuecomment-525072710
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added an update script, which can be used to generate all necessary files for a new release or when using a fork. 

I updated the package to the latest master of mastodon for now, because it contains https://github.com/tootsuite/mastodon/pull/11444 and I don't want to put effort into working around something that will be gone in a few weeks.
I also rebased it to master and removed yarn2nix from this PR since it is now available in nixpkgs.

At some point I will try to redo the packaging part to be much more clean, by just copying what's needed for every service, and making all the executables work properly (tootctl, ...).
