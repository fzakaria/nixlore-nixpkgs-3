From: "mcmtroffaes" <mcmtroffaes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: cross build improvement
Date: Wed, 04 Nov 2015 08:55:18 +0000
Message-ID: <10790.c153644041@nixpkgs.nixlore.dev>
In-Reply-To: <10790@nixpkgs.nixlore.dev>
References: <10790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10790#issuecomment-153644041
X-GitHub-Login: mcmtroffaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch that caused concern is now removed. Instead the nix script now does a simple postPatch sed invokation in crossAttrs to fix the windres reference in the makefile. The regular non-cross openssl build remains unchanged.

Hopefully this addresses the concern about applying unmerged upstream patches on the non-cross-build of openssl. I've kept a link to the upstream patch for reference.
