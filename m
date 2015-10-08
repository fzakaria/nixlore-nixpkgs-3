From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rewrite `fetchgitLocal`
Date: Thu, 08 Oct 2015 16:36:53 +0000
Message-ID: <10176.c146610542@nixpkgs.nixlore.dev>
In-Reply-To: <10176@nixpkgs.nixlore.dev>
References: <10176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10176#issuecomment-146610542
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra First of all, the old version used the same basic trick, I did not introduce it.

The idea, (before and after my changes) is the first derivation is impure, and generates a "token" used syntactically (via a dynamic import, readFile, etc). The second derivation, taking that "token" as a syntactic input (i.e. we have a dynamic import or readFile, both of which are monadic bind-like constructs) is thus pure---ideally the token would be a fixed-output hash to "proove" the purity.

I'd say the root problem is our treatment of local paths. It's impossible to write a derivation that relies on paths outside of the nix-store and isn't a fixed out, and expect it to be deterministic. Our current trick of copying local paths to the store amounts to the same thing as this fetch git local stuff: an initial impure step carefully constructed so as not to invalidate caching downstream.

Perhaps we ought to generalize this with impure derivations: they get built every time, but are hashed according to their contents not their inputs so as not to affect downstream. Instead of always copying local paths to the store, hopefully sandboxed builds can be the default so such paths just aren't accessible at all.

Note the once we have an intentional store, the content-hashing part of such impure derivations would simply fall out of the normal rules. Also, everything here could in fact be done in one big impure derivation, and downstream would still be cached just as well.
