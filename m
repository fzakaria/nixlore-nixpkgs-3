From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Deprecate platform aliases
Date: Wed, 29 Aug 2018 22:36:09 +0000
Message-ID: <45717.c417129336@nixpkgs.nixlore.dev>
In-Reply-To: <45717@nixpkgs.nixlore.dev>
References: <45717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45717#issuecomment-417129336
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As for deprecating `stdenv.system == "foo"`...

I agree with your huffman encoding, and desire to avoid confusing beginners with unnecessary options. But that's why I'm keeping `stdenv.is*`. Exact `system` checking is *never* good a good idea, whether on `stdenv.hostPlatform.system` or `stdenv.system`. It breaks down with CPU variants (did you really mean `armv6` and not `armv5`?), and also encourages listing all CPUs or all OSes when only one axis matters. As such I don't think it deserves special promotion.

It's cool to know the 95% lower bound, BTW. This is a good thing to point to to say that most things *ought* to cross compile :). Thank you for that.
