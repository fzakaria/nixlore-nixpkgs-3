From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: Pass --build --host on non-arm
Date: Tue, 22 Aug 2017 07:34:24 +0000
Message-ID: <28374.c323944029@nixpkgs.nixlore.dev>
In-Reply-To: <28374@nixpkgs.nixlore.dev>
References: <28374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28374#issuecomment-323944029
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg Well, I'm happy to write an RFC. I hope that we can lesson any pain with a fallback a) asserting build = host = target, b) setting both sorts of inputs as equal (for PATH and allowed requisites), and c) using an unprefixed shim toolchain. This would be for packages that aren't worth getting to cross compile---but still provide benefits in that the non-support is explicit.

As to generally going against the mold, https://exherbo.org/ does basically what I am proposing, and I am told they're quite diligent about submitting upstream patches too. I hope that means for the most important stuff the road is paved, and for the less important stuff at least we wouldn't be riding it alone. CC @eternaleye who can give a better status update on that distro.

-----

Anyways, since those changes themselves would be post 18.03 anyways, you fine with this for now? I think this is a fairly small step that's easy to change if we decide against the route I propose.
