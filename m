From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ldc: 1.10.0 -> 1.11.0, dmd: 2.081.1 -> 2.081.2, dtools: 2.081.1 -> 2.081.2
Date: Mon, 20 Aug 2018 20:16:56 +0000
Message-ID: <45355.c414448829@nixpkgs.nixlore.dev>
In-Reply-To: <45355@nixpkgs.nixlore.dev>
References: <45355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45355#issuecomment-414448829
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes that fixes the build, thanks.
There are still some deprecation warnings though:

lit/tangle/src/parser.d(212,14): Deprecation: package `std.regex` is not accessible here, perhaps add `static import std.regex;`
lit/tangle/src/util.d(48,25): Deprecation: `parser.matchAll` is not visible from module `util`
lit/tangle/src/util.d(48,45): Deprecation: `parser.regex` is not visible from module `util`
lit/tangle/src/util.d(48,68): Deprecation: `parser.matchAll` is not visible from module `util`
lit/tangle/src/util.d(48,88): Deprecation: `parser.regex` is not visible from module `util`
lit/tangle/src/util.d(50,29): Deprecation: `parser.matchAll` is not visible from module `util`
lit/tangle/src/util.d(50,49): Deprecation: `parser.regex` is not visible from module `util`
lit/tangle/src/util.d(54,41): Deprecation: `parser.canFind` is not visible from module `util`
lit/tangle/src/util.d(54,89): Deprecation: `parser.canFind` is not visible from module `util`
lit/tangle/src/util.d(69,24): Deprecation: `parser.canFind` is not visible from module `util`
lit/tangle/src/util.d(77,31): Deprecation: `parser.canFind` is not visible from module `util`

I might update the package in another PR.
