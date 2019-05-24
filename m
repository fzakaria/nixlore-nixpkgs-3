From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruby: --disable-rubygems for baseruby
Date: Fri, 24 May 2019 12:55:51 +0000
Message-ID: <61684.c495614510@nixpkgs.nixlore.dev>
In-Reply-To: <61684@nixpkgs.nixlore.dev>
References: <61684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61684#issuecomment-495614510
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think I'm the one that installed rubygems directly into the ruby installation. The reason was that rubygems had a security vulnerability and I wanted to make sure that all the ruby users would have the latest version available.

Nowadays Ruby upstream issues version bumps for Rubygems vulns (e.g. 2.6.2), so I think I'd like to go back to shipping the default version of RubyGems with Ruby, and making a seperate RubyGems package that could be used to get latest. Out of scope of this PR though.

> Regarding the priority, how about marking `bundler` with `lib.hiPrio`? `bundlerEnv` should respect that and prioritize it.

In `bundlerEnv`, I don't think this is an issue, because it only exposes the gem executables (no Ruby anything). `bundlerEnv`'s `.env` can be fixed by swapping the order of `nativeBuildInputs`.

But the case I'm really thinking of is this:

    nix-shell -p ruby -p bundler

If you can get one where Ruby beats Bundler because it's hash is sorted after Bundler's, it doesn't make a difference if you do

    nix-shell -p ruby -p 'hiPrio bundler'

You still get Ruby's Bundler.

Any ideas?
