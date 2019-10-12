From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why don't apple_sdk frameworks use __propagatedImpureHostDeps?
Date: Sat, 12 Oct 2019 02:36:29 +0000
Message-ID: <67166.c541275732@nixpkgs.nixlore.dev>
In-Reply-To: <67166@nixpkgs.nixlore.dev>
References: <67166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67166#issuecomment-541275732
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `__propagatedImpureHostDeps` only comes from `propagatedBuildInputs`, but does not come from `buildInputs`. I'm inclined to think that `__propagatedImpureHostDeps` just doesn't fit well into the model here, because there's two different reasons for needing impure host deps:

1. The derivation is a binary tool and needs impure host deps to run, and therefore any build step that invokes it needs the impure host deps too.
2. The derivation is a library so anything that links to it needs impure host deps.

For the first, only the immediate consumer needs the `__impureHostDeps`. For the second, everything that uses this derivation, directly or indirectly, may need it.

We could just optimize for the second and live with the sandbox being overly relaxed by including `__propagatedImpureHostDeps` from all `buildInputs`. Alternatively we could define a second set of host deps that distinguishes between the two cases.

That said, `__propagatedImpureHostDeps` is used so rarely that I'm inclined to just go with the first approach. In fact, outside of frameworks, it seems the only paths that are added is `/usr/lib/libobjc.dylib`, `/usr/lib/libobjc.A.dylib`, and `/usr/lib/libc.dylib`, which is pretty tame.
