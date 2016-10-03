From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Bundler env bins
Date: Mon, 03 Oct 2016 07:11:29 +0000
Message-ID: <19180.c251040823@nixpkgs.nixlore.dev>
In-Reply-To: <19180@nixpkgs.nixlore.dev>
References: <19180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19180#issuecomment-251040823
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure about Gemfiles that have things like require or File.open. I think we should allow to modify the filterSource list to whitelist some additional files by the user?

Oh drat -- very good point. I think it's probably infeasible to support pulling in a user's `Gemfile` that in turn depends on other files.

However, we could completely side-step that: if the nix expression that `bundix` dumps is equivalent to the `Gemfile.lock` (up to isomorphism) we could drop the `gemfile` and `lockfile` arguments and just recreate an equivalent `Gemfile` and `Gemfile.lock` from `gemset.nix`. Then users can have wildly complex `Gemfile`s if they'd like, but at the end of the day it all gets dumped into simple, static chunk of data. That would also obviate the need for the proposed `gemdir` trickery.

That's something I've wanted to do for a long while now, but I just haven't had the time to hack away at it.
