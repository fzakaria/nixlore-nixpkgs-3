From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Better Ruby/Bundler infrastructure
Date: Tue, 29 Dec 2015 14:58:52 +0000
Message-ID: <8612.c167804560@nixpkgs.nixlore.dev>
In-Reply-To: <8612@nixpkgs.nixlore.dev>
References: <8612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8612#issuecomment-167804560
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm 

> Have you had any thoughts on injecting runtime dependencies like openssl ? Right now it has to be done on the app level but I feel like it could be made part of the gem dependencies.

We should now have a pretty good story for handling dependencies ([example](https://github.com/NixOS/nixpkgs/blob/b6c06e216bb3bface40eb8ea6576b25f9b2971dd/pkgs/development/interpreters/ruby/gemconfig/default.nix#L103-L105)).

> Dealing with rubygems and bundler is quite insane. I wish they where only used to host, resolve and build dependencies. If fact it's possible to go one step further and completely abandon rubygems and bundler at runtime. All the runtime needs is all the ruby lib paths in the RUBYLIB environment variable. That also makes startup faster because no gem "activation" is necessary. (EDIT: rails is a different story because it depends on bundler specifically)

@copumpkin's idea was to create a mini-bundler - that is, implement just enough of the API to not break things, while most of the unnecessary logic could be chopped out. Something like that might be worth pursuing.
