From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] buildBazelPackage: poison all the fixed output derivations
Date: Mon, 24 Feb 2020 15:34:59 +0000
Message-ID: <80953.c590387363@nixpkgs.nixlore.dev>
In-Reply-To: <80953@nixpkgs.nixlore.dev>
References: <80953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80953#issuecomment-590387363
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The risk here is that we update bazel, rebuild everything but are not longer able to actually reproduce the fixed output.
> 
> Does this mean that if you try to build it instead of fetching it from binary cache, the output hashes don’t match?

Yeah, that is the exact case we are running into with TF right now. You would probably have to go back to Bazel 0.x (and the correct nixpkgs revision?) to reproduce the output.


> > ```
> > * We should verify that all the store paths that are being referenced from within the fixed output derivation are still valid. If they are not valid we should fail the build.
> > ```
> 
> I’m assuming “hashes still valid” means that if you rebuild a fixed-output drv, it produces the specified output hash.

Yes, currently we never check that since we are just happily fetching from the binary cache. There might be references to the store that were valid during "fixed output build time" (e.g. a year ago) but do not match with the currently available paths. This is hard to solve as e.g. bash might be referenced in the fixed output and that regularly changes whenever the the stdenv changes. That is also why I would like to disallow any store path references in the fixed output. I do not know how feasible that is tho…

> > If those do not match the build fails. This will avoid silently loosing the ability to reproduce the fixed output paths (in some cases).
> 
> So this is just a faster error path, because it disallows using a fixed-output package that was specified for a different bazel version?

Yes, exactly. We now get a fast error as soon as (the) one of the obvious issue(s) arises.
