From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntp: hardening with Canary, PIE, Full RELRO and FORTIFY_SOURCE
Date: Mon, 06 Apr 2015 15:45:52 +0000
Message-ID: <7212.c90118161@nixpkgs.nixlore.dev>
In-Reply-To: <7212@nixpkgs.nixlore.dev>
References: <7212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7212#issuecomment-90118161
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These changes shouldn't go in until they're fixed for non-Linux.

But, doing this in every security-critical expression is quite unscalable anyway. What would be better is instead if there was a component of `mkDerivation` that could automatically flick the right extensions on, for example, if you enabled `enableHardening` on the expression. This in turn can be a no-op (or use totally different options) on, say, OS X.

Ideally such a flag would actually be the _default_ and you would have to flick them off for particular expressions (perhaps speed sensitive ones, GCC itself for example probably wouldn't need it and only be slowed down), but that's a huge discussion waiting to happen.
