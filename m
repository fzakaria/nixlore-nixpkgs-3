From: "athas" <athas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ispc: set doCheck to false.
Date: Tue, 15 Oct 2019 05:47:07 +0000
Message-ID: <71134.c542047600@nixpkgs.nixlore.dev>
In-Reply-To: <71134@nixpkgs.nixlore.dev>
References: <71134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71134#issuecomment-542047600
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possibly by hacking the test runner script, but it'd have to be done differently for different platforms (the SSE4 failures I fixed in #70260 are not the same as the failures in #70846).  I think it is the wrong approach, and will just result in more maintenance in the future, so someone else would have to do it.  Considering that ispc is an obscure package and essentially unmaintained in nixpkgs, I recommend slimming it down and maximising the likelihood that it will merely continue building.
