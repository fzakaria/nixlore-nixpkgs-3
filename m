From: "ethanthoma" <ethanthoma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] popcorn-cli: 1.3.32 -> 1.3.35
Date: Wed, 09 Dec 2026 20:23:05 +0000
Message-ID: <597897.c7564634689@nixpkgs.nixlore.dev>
In-Reply-To: <597897@nixpkgs.nixlore.dev>
References: <597897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597897#issuecomment-7564634689
X-GitHub-Login: ethanthoma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209202305.HqdvnJERSRIhw0reIAVDY6fxawmzUQ53hYXBmvG5Y5s@z>

The darwin failure is from the test suite. Upstream binds to localhost listeners but the sandbox denies it (affects 3 tests). The other 6 fail bcause the macos system-proxy discovery panics inside the sandbox.

A temporary workaround it to skip these nine tests on Darwin using smthg like `checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [ ... ];` 

The remaining tests/version install check can stay enabled np and the linux testing should remain unchanged

I cant commit to this (bot) branch, not sure what's standard for this
