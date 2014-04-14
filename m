From: "alexanderkjeldaas" <alexanderkjeldaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Switch stdenv to GCC 4.8.0.
Date: Mon, 14 Apr 2014 20:54:36 +0000
Message-ID: <445.c40416876@nixpkgs.nixlore.dev>
In-Reply-To: <445@nixpkgs.nixlore.dev>
References: <445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445#issuecomment-40416876
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Apr 14, 2014 at 5:37 PM, Shea Levy notifications@github.com wrote:

> Theoretically with a Make implementation that runs each command as a
> derivation and recursive nix we might be able to get a more general and
> better-grounded version of ccache (and distcc). In the mean time though,
> it's not going to happen.
> 
> I'd rather not trade a demonstrated 10% increase for a theoretically
> possible 10x one. If you can show an actual implemented solution that has
> real performance gains but depends on bit-perfect determinism, fine. Until
> then, if we can't make PGO deterministic then users who need determinism
> will have to have a separate stdenv IMO.

This is a too simplified view of the trade-off.  It is deterministic builds
that reduces the attack surface to such that a "completely open" build
system is possible.  Deterministic builds is an enabler for lots of things
that increases security and build performance.

This "sacrifice" is similar to the performance penalty for using
encryption.  It only matters under attack.

To me it is hard to understand how a 10% increase in build performance is
worth sacrificing the added security for the whole distribution.  This
performance is a smaller difference than deciding between -O2 and -O3 while
it enables a completely different level of security for the distribution.

Asking people to use their own stdenv is not a solution in this case,
because it is the trust in the distribution itself that is being damaged.
The distributed ISO contains a non-deterministic gcc thus the ISO cannot be
verified by a third party.

As I mentioned, it is possible to overcome this by requiring every end user
to compile their own 3-stage profilebostrap version of gcc prior to
compiling anything locally.

This means that what is distributed, the ISO that is downloaded, is
deterministic, but in includes only a bootstrap stdenv that is used to
create the final stdenv which has a gcc with PGO.

That will have to add another stage to the stdenv bootstrap process, but
building a non-PGO gcc is fairly fast compared to the PGO one.

If that's an acceptable road to follow, I'd like to know.
