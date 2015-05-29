From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build GHC without GMP integer library
Date: Fri, 29 May 2015 12:17:37 +0000
Message-ID: <5493.c106786650@nixpkgs.nixlore.dev>
In-Reply-To: <5493@nixpkgs.nixlore.dev>
References: <5493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5493#issuecomment-106786650
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We probably don't have to worry about the Cabal flags as those are auto-detected at compile time based on the available build environment. Dependencies on `integer-gmp` are no problem, I suppose, because that name is defined as `null` anyway since it's a core library. I believe the changes mostly comes down to extending the GHC options to support that particular build variant.

Personally, I'd love a generic mechanism for our GHC builds that can be used to pass an arbitrary `build.mk` file so that people can build GHC with any option they please.
