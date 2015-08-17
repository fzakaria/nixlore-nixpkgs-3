From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `lib.isStorePath': Don't error on lists-of-derivations as input
Date: Mon, 17 Aug 2015 12:34:59 +0000
Message-ID: <9278.c131800399@nixpkgs.nixlore.dev>
In-Reply-To: <9278@nixpkgs.nixlore.dev>
References: <9278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9278#issuecomment-131800399
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's probably best to add a `isPath` primop to Nix, since then we can write `isStorePath = x: (isPath x || isString x) && ...)`.
