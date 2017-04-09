From: "nyarly" <nyarly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bundlerEnv: add platforms + support `gemspec`
Date: Sun, 09 Apr 2017 22:50:37 +0000
Message-ID: <23000.c292819289@nixpkgs.nixlore.dev>
In-Reply-To: <23000@nixpkgs.nixlore.dev>
References: <23000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23000#issuecomment-292819289
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following discussion with @zimbatm and some reflection of my own, I'm closing this in favor of a to-come PR.

We agreed that the existing bundlerEnv was too complex, primarily because it's trying to serve too many purposes. The use cases we identified were:

* "tool" gems, which from a Nix user's perspective are just another executable, like TaskJuggler or Jekyll.
* Rails apps, which need to set up an execution environment, but not put things into the path, like GitLab.
* `nix-shell` development environments for either of the above, plus library gems.

All three of these general use cases were using the same `bundlerEnv` expression, and as a result it's accreted a lot of configuration over time.

Rather than contribute further to that weird configuration, the plan is to produce separate expressions for different use cases, ideally with common behavior split out into its own expression.
