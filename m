From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: 2.11.5 -> 3.0.3
Date: Mon, 26 Oct 2015 12:21:40 +0000
Message-ID: <10620.c151116251@nixpkgs.nixlore.dev>
In-Reply-To: <10620@nixpkgs.nixlore.dev>
References: <10620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10620#issuecomment-151116251
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Theoretically yes, but from what I can tell the main change are just different defaults for some options; and a new `compatibility_level` option indicating the configuration version (which the old postfix versions don't support AFAICT, and this is the reason the nixos module doesn't work with them).  We could also leave out the `compatibility_level` option, but this generates lots of warnings and upstream only recommends using it for migration.

This is not like the difference between python2 and python3; here you'd just have to override the options with their old defaults (if they are not already overriden by the nixos module, and we were already setting `mynetworks_style` to its new default anyway).

As far as I can tell, there is no reason to continue using the old postfix versions.
