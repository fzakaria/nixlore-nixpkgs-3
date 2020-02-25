From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] buildBazelPackage: poison all the fixed output derivations
Date: Tue, 25 Feb 2020 11:13:13 +0000
Message-ID: <80953.c590815428@nixpkgs.nixlore.dev>
In-Reply-To: <80953@nixpkgs.nixlore.dev>
References: <80953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80953#issuecomment-590815428
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't this an issue with fixed output derivations in general?

Yes, it’s inherent in their design. The person using them has to guarantee referential transparency, which in this case means “running the fixed-output builder is *always* going to produce the same result, up to some networking issues”. You can kinda assume that for fetchurl (for reasonably stable URLs, but that’s why nixpkgs has a mirror cache for that).

This means the onus here is on the creator of `buildBazelPackage`, and they have done a bad job by mis-/abusing the power of fixed output derivations, sacrificing correctness for temporary gain (and other people’s lifetime …).

The right solution is having a generator which goes from `WORKSPACE` files (which contain the relevant dependency’s hashes!) to a nix file with `fetchurl` calls, like we do for the build of bazel itself.
