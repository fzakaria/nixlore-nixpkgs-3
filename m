From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inventory of Crypto libraries
Date: Sun, 20 Dec 2026 15:40:30 +0000
Message-ID: <598096.c7889554602@nixpkgs.nixlore.dev>
In-Reply-To: <598096@nixpkgs.nixlore.dev>
References: <598096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598096#issuecomment-7889554602
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220154030.zcKp97hS-UT2VVv_13gq3Az-LBocPnGS4jb02FPdEnI@z>

> IMHO we should have this written down somewhere in our documentation.

This is a bit more complex than it may seem. That list is a snapshot, and ultimately not that one-dimensional. At the moment it is mostly true with the limitations we currently have, but we'd also probably want to relax it a bit if it should go to docs. Similarly, i bet we have some vendored but modern crypto libraries (e.g. i know Tor vendors an openssl but keeps it updated) that are fine. And as much as i wish, we won't get rid of the gnu stuff (especially not gpg) any time soon. Differentiating that in a way i feel comfortable to be quoted on is quite hard. This is also what i understand @cpu's valid criticism boils down to, after chatting more on matrix.

> how much reusable tooling we can get out of this?

Probably a bit, mostly tooling around "which functions of a dependency are linked into a package" which in itself could be interesting. I expect the crypto-specific half of that task is much more narrow in its uses elsewhere.

> Do you happen to have a smarter idea than per-module checks

No. This one is painful. Realistically i'll run my own infra against https://github.com/torqvana/zeek-pqc for a bit and manually investigate TLS connections that aren't PQC, but that will not be a full scan of nixpkgs. The easy ones are the binary decision "PQ yes/no", after which we'll have a lot that are compatible-by-default (e.g. just "give me tls 1.3" and whatever tls library we use does the decision and defaults to PQC). Everything else will likely be the responsibility of module maintainers.
