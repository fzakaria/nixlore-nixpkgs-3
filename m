From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC on MacOSX Yosemite can't include <math.h> because it lives in /usr/include, which isn't searched
Date: Thu, 04 Jun 2015 11:10:20 +0000
Message-ID: <6390.c108843925@nixpkgs.nixlore.dev>
In-Reply-To: <6390@nixpkgs.nixlore.dev>
References: <6390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6390#issuecomment-108843925
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I documented the problem and the work-around at https://github.com/NixOS/cabal2nix/blob/master/doc/user-guide.md#builds-on-darwin-fail-with-mathh-not-found.

My understanding of this issue so far is that `ghc` will not find header files located in `/usr/include` on Darwin --- which is good ---, but unfortunately the system header `math.h` resides in `/usr/include`, which is bad. Now, the work-around simply sledgehammers the impure location into the global search path to avoid the problem. This is not exactly pretty, but we don't have a better solution until the time there is a pure stdenv for Darwin. 

@cstrahan, @copumpkin, does that summary sound about right?
