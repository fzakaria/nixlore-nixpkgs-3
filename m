From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Improved makeOverridable
Date: Sat, 22 Jul 2017 09:43:05 +0000
Message-ID: <27319.c317171350@nixpkgs.nixlore.dev>
In-Reply-To: <27319@nixpkgs.nixlore.dev>
References: <27319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27319#issuecomment-317171350
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cstrahan
> As I understand it (and perhaps @ElvishJerricco can correct me if I've got any of this wrong), the idea is that the output is a projection of the usual fixpoint. Now, when you override/extend/overridePackage the set, you're tweaking the underlying fixpoint, and you get a new resulting projection. This allows for a different interface to be exposed to the end user rather than the inner fixpoint.

There is no such thing as outer / inner fix-point, except added in these patches.  The reason why it is added is totally obscure to me.  Making relations between the final set of packages should be done through `self`, which is supposed to take the latest state of the packages.  Adding an additional fix-point on top of `self` does not add any new feature which is not supported by the `self` fix-point already.

I do not understand why we need this extra fix-point.  If this work would be rewritten without this extra fix-point then I would more inclined to accept it.
