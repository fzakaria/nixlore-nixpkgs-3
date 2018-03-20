From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: isArm -> isAarch32
Date: Tue, 20 Mar 2018 15:22:14 +0000
Message-ID: <37401.c374638074@nixpkgs.nixlore.dev>
In-Reply-To: <37401@nixpkgs.nixlore.dev>
References: <37401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37401#issuecomment-374638074
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg What I don't understand about your argument is I didn't rename any *concrete* architecture. `arm` `armv5tel` `armv6l` `armv7a` form our current (arbitrary) whitelist, just as as before. And so target triples will be parsed or not parsed just as before. Target triple wise, these are only called "arm" insofar that they start with arm. Target triple land doesn't have equivalence classes.

CPP is a better of your argument. Yes `__arm__` is defined just for 32-bit, and `__aarch64__` just for 64-bit.  *But*, `__ARM_ARCH_8` and similar is defined in both cases (when the chip in question is new enough), so clearly the open source community also think Aarch64 is ARM. The treatment of `__arm__` looks more like a necessity for backwards compatibility than something anyone would desire in a vacuum.

We, with our monorepo, are not so constrained by backwards compatibility, and again, by not defining an `isArm` at all, we avoid directly contradicting any past precedent.
