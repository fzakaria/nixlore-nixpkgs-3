From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmq-server: 3.6.10 -> 3.6.15 (and various improvements)
Date: Wed, 11 Apr 2018 15:49:50 +0000
Message-ID: <35194.c380501832@nixpkgs.nixlore.dev>
In-Reply-To: <35194@nixpkgs.nixlore.dev>
References: <35194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35194#issuecomment-380501832
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think I have this fixed in 037e5d8

That is, in fact, not a correct fix. The `getconf` attribute defaults to the glibc closure. Would be nicer to do such things through PRs instead of pushing directly. I suggest we revert that and add a better solution (that is one that extracts the getconf binary into its own derivation like my PR here did).

Edit: Okay, I’m confused; it *is* a pull request?
