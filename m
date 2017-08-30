From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/piwik: Adjust to recent NixOS changes, use nginx's virtualHost instead of replicating
Date: Wed, 30 Aug 2017 19:17:04 +0000
Message-ID: <28749.c326091436@nixpkgs.nixlore.dev>
In-Reply-To: <28749@nixpkgs.nixlore.dev>
References: <28749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28749#issuecomment-326091436
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noted the `hasAttr "webServerUser" cfg` used in the assertion & warning always returns `true` regardless of the attribute being defined (for no reason apparent to me), and therefore the assertions did not work as expected.

I just updated the “Make webServerUser default to nginx” commit to use an explicit null value as default for webServerUser so I can just check for `!= null` instead.
