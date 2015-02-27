From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bring back `rubyLibs`, as people are still using it.
Date: Fri, 27 Feb 2015 19:58:59 +0000
Message-ID: <6580.c76461380@nixpkgs.nixlore.dev>
In-Reply-To: <6580@nixpkgs.nixlore.dev>
References: <6580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6580#issuecomment-76461380
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm proposing that people use bundix for packaging applications going forward, using a Gemfile.lock to specify the specific versions of the dependencies they need. No one expressed any interest in keeping the `rubyLibs` model of packaging for Ruby back when I was wrapping up the "pleasant ruby" PR, but if someone can provide a compelling argument for keeping it around as a first class citizen, I think it would be fairly trivial to both keep that old model of packaging _and_ move it forward.

I'd really like to hear from Ruby∩NixOS developers, and know how they feel about `rubyLibs` vs the `Gemfile`-centric approach that bundix takes. Do people really _want_ `rubyLibs`, or is it just that people still need time to migrate over?

Personally, I think the `rubyLibs` approach just doesn't work too well in practice. For development of a Ruby project, `Gemfiles` are the de facto way to specify dependencies. The `rubyLibs` approach can't be used during development, because the `Gemfile`/`Gemfile.lock` demand specific versions (although, I suppose we _could_ offer a utility analogous to our "cabal jailbreak", allowing one to at least patch up their `Gemfile.lock` to match the versions in `rubyLibs`. Any thoughts here?). Therefore the bundix approach is necessary if we want to support developers, so I figure it might as well be "the" way.
