From: "dnaq" <dnaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustCrate: erroneously builds binary as library
Date: Thu, 04 Jul 2019 19:48:53 +0000
Message-ID: <64313.c508565243@nixpkgs.nixlore.dev>
In-Reply-To: <64313@nixpkgs.nixlore.dev>
References: <64313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64313#issuecomment-508565243
X-GitHub-Login: dnaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the heuristic is wrong as well. I also tried building a library crate that didn’t have a lib.rs using cargo with the source file named the same as the library. Cargo refused to build it that way, so I believe we should remove those lines. Still it might be nice to test to make sure that nothing else breaks.
