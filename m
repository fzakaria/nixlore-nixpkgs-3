From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [18.09] set min version back to 1.11
Date: Sun, 09 Sep 2018 08:07:36 +0000
Message-ID: <46401.c419698383@nixpkgs.nixlore.dev>
In-Reply-To: <46401@nixpkgs.nixlore.dev>
References: <46401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46401#issuecomment-419698383
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As a rule, we should make sure it is always be possible to upgrade yearly, 

I don't think we should do this.

How many users do we think this is relevant for? I would assume a big majority do not skip a version, and #46387 lists 3 viable (not even complicated) workarounds that just need to be well documented. 

Forcing ourselves to generally support upgrades from two versions back will result in a 1.5 year delay in fully using major nix updates (with beneficial new language features like placeholders) and phasing out old stuff, like deprecated options etc. It also increases the complexity of  maintenance ("this cannot be cherry-picked to stable, it uses a placeholder, not allowed in 18.09...") and is likely to generate more bugs.
