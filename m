From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixes go 1.1.2 compilation on OSX Maverick
Date: Sun, 17 Nov 2013 21:52:36 +0000
Message-ID: <1231.c28665122@nixpkgs.nixlore.dev>
In-Reply-To: <1231@nixpkgs.nixlore.dev>
References: <1231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1231#issuecomment-28665122
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's true that not everyone is affected and that disabling gccgo prevent from some go programs to compile (those who rely on external C libraries).

There are two bugs introduced by Xcode 5's compiler tool-chain. One where libgcc.a is missing and one where clang is outputting some broken code, both affecting gccgo. The go team is aware of the issues and will have a fix available for go 1.1.3. For the details see http://code.google.com/p/go/issues/detail?id=5926
