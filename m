From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Deprecate platform aliases
Date: Wed, 05 Sep 2018 21:52:14 +0000
Message-ID: <45717.c418893591@nixpkgs.nixlore.dev>
In-Reply-To: <45717@nixpkgs.nixlore.dev>
References: <45717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45717#issuecomment-418893591
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To expand a bit: The current cross-compilation infrastructure was merged on the premise that it wouldn't affect users who don't care about cross-compilation, but being forced to write stdenv.buildPlatform.system does affect them.

Yes I agree this is the heart of the matter. By proposing deprecating these things, I'm beginning to end the experimental phase of cross compilation experiment with the conclusion that it was successful. My intent is *is* to force people to give 5 seconds worth of thought to cross compilation if the `stdenv.is*` predicates don't work for their use-cases (and they do support the *vast* majority of use-cases). I don't think that is too onerous at all.

> I can remember those but not `stdenv.buildPlatform.system`.

Have you *tried* using them? Maybe with my deprecation notice you would remember them.

> how are these better?

`system` is rarely a good way to do anything but choose prebuilt binaries. (Even then, it is bad for platforms with more than one ABI and `hostPlatform.config` is a better choice). I don't want to promote the attribute which is poorly suited to most tasks. I rather push people towards `stdenv.is*`.

> who declared them to be obsolete

This PR is proposing that they be so declared. If that were already the consensus I wouldn't have gone asking for review in multiple places.

> On deprecation warnings or removals: they're very annoying in out-of-tree modules that have to support multiple Nixpkgs versions.

Is this a real use-case? Every commercial project I've seen pins an exact nixpkgs revision for stability. Using old stable channels is insecure and not recommended.

Regardless, all of these alternatives date back to at least 17.09. I think 3 stable releases (17.09, 18.03, 18.09) is plenty.
