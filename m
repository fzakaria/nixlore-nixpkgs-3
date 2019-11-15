From: "happy-river" <happy-river@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Fri, 15 Nov 2019 04:47:41 +0000
Message-ID: <60788.c554210727@nixpkgs.nixlore.dev>
In-Reply-To: <60788@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#issuecomment-554210727
X-GitHub-Login: happy-river
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually it does work by using the migration chain, it's just quite slow.

It's too slow for the amount of patience I have, so I found a way to test whether a postgresql database has no tables yet and use `rake db:schema:load` instead of `rake db:migrate` in that case.  I've also ported the two mastodon tests to the new Python test driver.  Both commits can be found in my [mastodon-python-tests](https://github.com/happy-river/nixpkgs/tree/mastodon-python-tests) branch, which is based on this pull request rebased onto a recent master.
