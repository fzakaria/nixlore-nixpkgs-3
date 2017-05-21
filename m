From: "nyarly" <nyarly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] BundlerEnv, now with groups and paths
Date: Sun, 21 May 2017 23:55:29 +0000
Message-ID: <25980.c302972034@nixpkgs.nixlore.dev>
In-Reply-To: <25980@nixpkgs.nixlore.dev>
References: <25980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25980#issuecomment-302972034
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One driver of a new PR was @zimbatm's comment that the existing bundlerEnv was already pretty complicated.

As I've been working through this again, I think that much of that complexity is inherent - or at least external to Nix. One of the core difficulties is that, if you're trying to install a gem-ified tool and it's specific requirements, there's kind of two ways in Rubyland to do that: the `gem install` way and the `bundle install` way. There could be a "Nix way" as well, but so far we've tried to hew as close to `bundle install` as possible, which is closer to the Nix approach.

A user of a Ruby gem, though, expects for binaries to be installed as described by the gemspec. The `buildRubyGem` builder parses a lot of that out into files when it builds a gem, but there's no way for a `bundlerEnv` expression to know _a priori_ what binaries a gem will produce, which reduces us to the bin-stubs.rb solution.

What I contemplate as a follow on is a rubyTool builder with explicit `binaries` and `scripts` attributes, which could then simply do a linkFarm of the binaries and wrappers of the scripts, again using `basic.nix` as a a basis. That'd also lead to easier-to-package Rails apps.
