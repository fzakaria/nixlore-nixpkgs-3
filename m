From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cocoapods: 1.5.3 -> 1.6.0
Date: Mon, 11 Feb 2019 03:38:17 +0000
Message-ID: <55471.c462212089@nixpkgs.nixlore.dev>
In-Reply-To: <55471@nixpkgs.nixlore.dev>
References: <55471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55471#issuecomment-462212089
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAICT there's no need to actually run `bundler install`, all we really need is the `Gemfile.lock` which is what `bundler lock` gives us.

The `bundix` README does suggest it looks in the `bundler` cache for the gems and falls back to fetching from remotes if it can't find the gem. I'm not sure if there's a benefit to this approach, but if so, the README suggests this should be generated via `bundler package`, not `bundler install`.

And finally, if we are going this route, we may as well just use a relative directory instead of making a temporary one. If you do use a temporary directory, at the very least you need quotes around `$BUNDIX_CACHE` in case the configured `$TMPDIR` has a space in it.
