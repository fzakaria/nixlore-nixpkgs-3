From: "anka-213" <anka-213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC fails because argument list created by nix is too long
Date: Mon, 20 Sep 2021 13:23:23 +0000
Message-ID: <41340.c922924402@nixpkgs.nixlore.dev>
In-Reply-To: <41340@nixpkgs.nixlore.dev>
References: <41340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41340#issuecomment-922924402
X-GitHub-Login: anka-213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we do something to detect when we get many copies of the same argument in an argument list and/or try to deduplicate it? The instance of this I ran into had everything included 5 times, when only one instance would have been sufficient.

We would of course need to be clever to not have tons of false positives, but `:` separated lists like `PATH` should be fairly safe to deduplicate.
