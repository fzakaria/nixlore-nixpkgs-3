From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] module system: type merging for enum, nullOr and listOf
Date: Sat, 10 Sep 2016 17:43:42 +0000
Message-ID: <18380.c246125231@nixpkgs.nixlore.dev>
In-Reply-To: <18380@nixpkgs.nixlore.dev>
References: <18380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18380#issuecomment-246125231
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp

Indeed, the functor idea is a great one. Thanks!
I like the new code a lot more :)

I slightly adapted your suggestion to something I found more practical to implement:
- `wrapped` and `payload` are not lists but just the `values` or `elemType` of the type to simplify the default merging
- added a binary operation to combine payloads values, `binOp`, to make the default type merging function as generic as possible

Other changes:
- the removed check is back and augmented with a condition that verifies that types are not mergeable
- I took the freedom to refactor a little the check condition to make it easier for the eyes

I tried to play with `nix-repl` but couldn't find a way to check that two functions are identical, so I restored the previous check for the moment.

```
> let a = x: 1; b = y: 1; in [ (a == a) (a == b) ]
[ false false ]
```

Maybe I am missing something obvious here?

There is always the possibility to add a string representation of the type function name to the functor in case function check is not possible, but I would prefer to have your opinion before going this way.

Note: I let the changes in a separate commit for easier review, but will squash when the PR will be ready.
