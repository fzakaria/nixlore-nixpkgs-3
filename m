From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texFunctions: Fix lhs2tex helper derivation
Date: Tue, 11 Sep 2018 10:02:23 +0000
Message-ID: <46513.c420218666@nixpkgs.nixlore.dev>
In-Reply-To: <46513@nixpkgs.nixlore.dev>
References: <46513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46513#issuecomment-420218666
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Coincidentally, a fix for this was pushed upstream here a few hours ago:

https://github.com/kosmikus/lhs2tex/issues/69:


It wasn't caught because Hydra doesn't build `lhs2tex`:

https://github.com/NixOS/nixpkgs/commit/b6b13e45f8a9aa5b37a04636fdc9383e4ee7db9d

I'm not sure what 'assertion error' the commit seems to refer to, but I think it's safe to remove the `dontDistribute` stanza
However,  I don't see a reason not to build it.  `lhs2tex` is fully standalone, and doesn't depend on any `texlive` package.
