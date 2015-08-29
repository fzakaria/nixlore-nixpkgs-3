From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bash build failure on 15.09
Date: Sat, 29 Aug 2015 13:04:06 +0000
Message-ID: <9504.c135983841@nixpkgs.nixlore.dev>
In-Reply-To: <9504@nixpkgs.nixlore.dev>
References: <9504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9504#issuecomment-135983841
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The store itself is fundamentally impure, and so its state-space {(0,0),(1,0),(0,1),(1,1)} comes and bites us..
Before it was just {0, 1}, and so trivial to handle..

The state of a derivation evolved from a boolean to an N-tuple.

The state-space of a derivation evolved, in the general case, from {0, 1} to an infinite set of N-tuples of booleans.
