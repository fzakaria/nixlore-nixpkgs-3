From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRebar3 and buildMix depend less on hex registry
Date: Wed, 10 May 2017 04:34:31 +0000
Message-ID: <25655.c300371160@nixpkgs.nixlore.dev>
In-Reply-To: <25655@nixpkgs.nixlore.dev>
References: <25655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25655#issuecomment-300371160
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hex2nix isnt building now because I somehow broke `rebar3 escriptize` with these changes. This is turning into a real mess; I'm getting pretty aggravated by rebar3 not being able to reliably use dependencies I'm laying at its feet. The lack of documentation, code clarity, command-line options, and debug logging in rebar3 is wearing my patience thin.

I might just abandon this and port all my projects to Mix, unless someone who's familiar with the rebar3+nix-bootstrap can offer a better solution than my moving `_build/default/lib/*` to `_checkouts/*`, because even if I get that to work, it feels like way too many hacks to accommodate what should be a more robust build tool.
