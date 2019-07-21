From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Sun, 21 Jul 2019 10:42:01 +0000
Message-ID: <60788.c513542934@nixpkgs.nixlore.dev>
In-Reply-To: <60788@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#issuecomment-513542934
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think one goal of NixOS module authors should always be to make as little configuration work for the user as possible so that a normal user of a software who just doesn't care how things are implemented can type `services.foo.enable = true;` and not too much more to have a working service.

I think another goal should be to allow advanced users a reasonable amount of customization so they aren't locked in with generic options that the module author wrote.

Many modules automatically provision databases and most of those have a `database.createLocally` option which defaults to`true`. Advanced users should feel free to set that to false because they know what they want and how to achieve it.
