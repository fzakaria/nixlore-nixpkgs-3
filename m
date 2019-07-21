From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Sun, 21 Jul 2019 08:28:54 +0000
Message-ID: <60788.c513534271@nixpkgs.nixlore.dev>
In-Reply-To: <60788@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#issuecomment-513534271
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have another idea on how we can make it easier to use a custom mastodon source. When overriding the mastodon source, the package is built locally, so the Hydra restrictions don't apply. 
There is still the problem with gemset.nix and yarn.nix containing extra information that needs to be fetched from the internet, but this could be worked around with a fixed-output derivation, although I think someone was discouraging this.
