From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildPackages should not know about the top-level targetPlatform
Date: Tue, 27 Feb 2018 00:52:14 +0000
Message-ID: <35543.c368706469@nixpkgs.nixlore.dev>
In-Reply-To: <35543@nixpkgs.nixlore.dev>
References: <35543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35543#issuecomment-368706469
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok so I talked to @shlevy a bit on IRC, and here is me-written and perhaps jointly-editted (woo super perms!) summary:

1. The hats we're wearing for this discussion are a nice division of labor where I am coming from overhauling all this core infra, and @shlevy is thinking about the ease of maintaining individual packages. We both agree its important the core infra handle the common and obscure cases alike, because all the language-specific infra on top shouldn't be reinventing this stuff. We also agree the common case `mkDerivation` or whatever should be easy and intuitive. If people, exposed to the full power, use the wrong type of dep, then we loose the composability that handling the obscure case so deeply was supposed to give us!

2. We basically agree on what the core infra should support, e.g. the use of these two axes, as annoying as it is, to support compilers. So while we can still bikeshed the `deps*` naming scheme, something that is isomorphic would be the result.

3. We don't yet agree on what the default handling of `nativeBuildInputs` should be. The "primary compiler" of a derivation (e.g. GCC for C package, GHC for Haskell package, etc) is `build->host` (`depsBuildHost`) in the current naming scheme. @shlevy feels strongly that additional compilers tend to be used for on-the-fly built, used, and discarded build tools; that would be `depsBuildBuild`. I am on the fence. 

   This boils down however into thinking which is more important, the more often syntactically mentioned compiler (the secondary one, since some language glue code typically handles the primary one) or the more often excised code path, which is obviously the primary compiler. Naturally, I, with my infra hat on, am sympathetic to the latter, while @shlevy, wearing an individual package maintainer hat, is thinking about the former.

4. The easily agreed upon point with that is that the core stdenv infra should probably not be using legacy names (like `nativeBuildInputs`). The fact that there is no `depsBuildHost` but the name must be interpolated makes teaching and reading the infra harder. Conversely, by not using legacy names, we can take the core infra, and me (!), out of this debate, letting the package maintains decide what existing uses of `nativeBuildInputs` best map to.

   The easiest way to do this is make like a `stdenv.mkDerivationExplicit` (to be bike-shed, of course), and then desugar `buildInputs` and `nativeBuildInputs` completely away in `stdenv.mkDerivation`. Now there are a number of bash uses of the legacy names that would need to be changed, but now that the infra has landed, I don't think that will be so bad to debug.

5. The remaining bike-sheds are
  1. What is the right meaning of the now-just-sugar `nativeBuildInputs`, as discussed.
  2. Is there a better (probably-isomorphic) naming scheme for my internals than `depsBuildBuild`.
  3. What's a better name than `mkDerivationExplicit`.

6. On a separate note, I am better appreciating @shlevy's point about the autoconf terminology needing to be replaced. As I wrote above, I knew it sucked, but thought perhaps sticking with existing names was still better than new ones. But I see everyone messing up the names, even people who clearly know what's going on by the 100s (!!!) of packages of they've fixed. And the names we could use, credit @eternaleye, are just so damn slick: "build", "run", "emit". Wow, so clear; autoconf you don't stand a chance.
