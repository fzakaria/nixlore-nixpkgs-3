From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Better Ruby/Bundler infrastructure
Date: Tue, 01 Sep 2015 10:27:59 +0000
Message-ID: <8612.c136667248@nixpkgs.nixlore.dev>
In-Reply-To: <8612@nixpkgs.nixlore.dev>
References: <8612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8612#issuecomment-136667248
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 for the new approach. It should solve having to re-build all the ruby dependencies whenever the gemset.nix is changing.

Have you had any thoughts on injecting runtime dependencies like openssl ? Right now it has to be done on the app level but I feel like it could be made part of the gem dependencies.

Dealing with rubygems and bundler is quite insane. I wish they where only used to host, resolve and build dependencies. If fact it's possible to go one step further and completely abandon rubygems and bundler at runtime. All the runtime needs is all the ruby lib paths in the RUBYLIB environment variable. That also makes startup faster because no gem "activation" is necessary. (EDIT: rails is a different story because it depends on bundler specifically)
