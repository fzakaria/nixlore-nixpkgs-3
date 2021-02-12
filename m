From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP agda: Add libraries semi-automatically from package-index
Date: Fri, 12 Feb 2021 10:12:48 +0000
Message-ID: <87903.c778104491@nixpkgs.nixlore.dev>
In-Reply-To: <87903@nixpkgs.nixlore.dev>
References: <87903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87903#issuecomment-778104491
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     * list of agda versions that the library works with
> 
>     * list of dependencies including their version

I think there are two points in the design space here:

1. All libraries should be in sync and up to date with the latest Agda & dependency versions
2. Every package can work with older versions of everything, but these versions need to be specified

1. is more coherent, simpler, puts pressure on the ecosystem to always update, risks losing packages that aren't regularly maintained
2. is more flexible, more complex, leaves the ecosystem in peace, harder to maintain

My impression is that I've been pursuing 1., but you prefer 2.?

One thing about 2. that is hard: It needs a dependency resolution mechanism. Assume you have a dependency triangle where A depends on B, B depends on C, and A also on C. Assume that some version of A needs a newer version of C than B can handle. Then this won't work in Agda because the module namespace is global. It's the same in Haskell. We would need to detect this and try to solve the constraints somehow. This is really complicated, and I believe nixpkgs is not the right place for that.

It can be simplified by saying that a dependency cannot have a version range, but must have a definite version. (Possibly, a right open interval might do as well.) Then the above case would be simply rejected. But then a lot of cases that would compile are rejected because the version bounds need to be maintained. If we maintain the version bounds then that could work. Optionally we can apply pressure on the ecosystem to increase the bounds.

So my impression is this can only work either with 1., or with 2. but really simple dependency version specifications.
