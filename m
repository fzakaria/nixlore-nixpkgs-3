From: "aflatter" <aflatter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Pleasant Ruby support
Date: Sun, 31 Aug 2014 21:22:18 +0000
Message-ID: <3491.c54001751@nixpkgs.nixlore.dev>
In-Reply-To: <3491@nixpkgs.nixlore.dev>
References: <3491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3491#issuecomment-54001751
X-GitHub-Login: aflatter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So during development, you actually install gems into your project directory using bundler and only use the Nix expression for deployment? Did you look into overriding `Bundler::Definition#lock`? I found a discussion around exposing hooks [here](https://github.com/bundler/bundler-features/issues/8).

I'm also interested in your thoughts about `gems.nix` not containing actual derivations. Is this something you'd like to merge?

I'm wondering how many parts of Bundler can be replaced by just using Nix instead. Maybe it would be an interesting to create a gem that exposes a Bundler-compatible API:
- `Bundler.setup` would set the `GEM_PATH` after making sure that the correct gems are available in the Nix store.
- `bundle install` would build the required derivations

The gem would fall back to using Bundler as a library for what it does best: calculating the exact set of gems required by the application. Thoughts?
