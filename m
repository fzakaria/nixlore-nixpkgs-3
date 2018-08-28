From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Deprecate platform aliases
Date: Tue, 28 Aug 2018 21:43:19 +0000
Message-ID: <45717.c416750790@nixpkgs.nixlore.dev>
In-Reply-To: <45717@nixpkgs.nixlore.dev>
References: <45717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45717#issuecomment-416750790
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, not deprecating of course implies not removing. It appears that toplevel `buildPlatform` etc. have existed since like 17.09, so they cannot be removed without breaking code. What can still be done is to have in-tree uses of Nixpkgs use `stdenv.fooPlatform` consistently.

`stdenv.system` can be made work correctly when cross compiling by setting `passthru.system = hostPlatform.system` in stdenv, so such code is fine.

I don't understand how this `configureFlags` stuff is related at all. No reason to do that either.

> I'm probably getting confused by build/host/target again, but shouldn't the source tarball conditions use targetPlatform?

I've started to think that having `targetPlatform` as a 'global' attribute in the stdenv was a mistake. Among the confusing autotools platform terminology it always sounds the 'correct' one wrt. terms that most people usually use, but in reality it is only ever relevant to things like compilers, assemblers or linkers. Thus it should be an explicit input parameter to the gcc, binutils etc. derivations and not global so people can't use it accidentally.
