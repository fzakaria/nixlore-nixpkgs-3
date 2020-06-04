From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m4b-tool: init at 0.4.2
Date: Thu, 04 Jun 2020 18:59:34 +0000
Message-ID: <87957.c639055518@nixpkgs.nixlore.dev>
In-Reply-To: <87957@nixpkgs.nixlore.dev>
References: <87957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87957#issuecomment-639055518
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just came to think... Is there a point of building three different packages of this package? One for each version of PHP.

I mean, since it's just a tool it should work fine to just use a single version. Some other tools it actually makes a difference for (such as composer, phpcs, phpcbf, phpstan etc). But this doesn't interact with actual PHP code.

So I'm thinking that it would fit better in like `pkgs/tools/audio/m4b-tool` and be registred in `all-packages.nix` as a normal package. And then just depend on the default php attribute. That way we only get one variant of the package.
