From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ipfs tests are broken
Date: Wed, 04 Dec 2019 16:46:16 +0000
Message-ID: <74000.c561730657@nixpkgs.nixlore.dev>
In-Reply-To: <74000@nixpkgs.nixlore.dev>
References: <74000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74000#issuecomment-561730657
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right - it's not added to `all-tests.nix` yet (but should be, if it gets fixed).
Until then, `nix-build nixos/tests/ipfs.nix` should work too.

I don't know about upstreams coding practices, but I assume the tests did once work.

There's no point in shipping broken tests in nixpkgs. If we can't get them to work, we should drop them. In general, tests help maintainers to verify things are still working, or at least not broken in very basic ways.

adding @rvolosatovs and @veprbl because of https://github.com/NixOS/nixpkgs/pull/68159, any opinions?
