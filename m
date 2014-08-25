From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Stdenv depcheck
Date: Mon, 25 Aug 2014 21:19:10 +0000
Message-ID: <3783.c53334682@nixpkgs.nixlore.dev>
In-Reply-To: <3783@nixpkgs.nixlore.dev>
References: <3783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3783#issuecomment-53334682
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we used to build GCC twice, but it has the obvious downside of (almost) doubling the build time of stdenv. Another possibility is to just update the bootstrap tools to GCC 4.8.

I don't see the security aspect. Issues like https://github.com/NixOS/nixpkgs/pull/3574 are about accidental increases in closure size, not security. You're right about the recursive aspect though, that might be something to support in Nix.
