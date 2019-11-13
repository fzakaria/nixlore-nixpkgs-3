From: "Ptival" <Ptival@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.InteractionTrees: init at 1.0.0
Date: Wed, 13 Nov 2019 20:29:25 +0000
Message-ID: <73075.c553587956@nixpkgs.nixlore.dev>
In-Reply-To: <73075@nixpkgs.nixlore.dev>
References: <73075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73075#issuecomment-553587956
X-GitHub-Login: Ptival
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I noticed it builds against coq-ext-lib 0.10.3, but the author of InteractionTrees warned against it, because they define some notation at level 60:

https://github.com/DeepSpec/InteractionTrees/blob/d408b9151f7f77d1ab0b8a0f2d57f210e16206ae/theories/Core/ITreeDefinition.v#L243-L249

whereas coq-ext-lib changed said notation to level 61:

https://github.com/coq-community/coq-ext-lib/blob/672e63a575c110cf5c76b42172037b0e1a111f39/theories/Structures/Monad.v#L73-L79

The following script:
```
From ExtLib Require Import Monad.
From ITree  Require Import Simple.
Import ITreeNotations.
Import MonadNotation.
```

fails with:
```
Error:
Notation "_ >=> _" is already defined at level 60 with arguments constr at next level, constr at level 60
while it is now required to be at level 61 with arguments constr at next level, constr at level 61.
```

which is why `InteractionTrees` has an upper bound to `coq-ext-lib` at `0.10.2` in its opam configuration.

I agree about removing the excess versions of all packages, but I think w.r.t. this issue we can either:
- package `InteractionTrees` as it is in this PR,
- only package `InteractionTrees-1.0.0` and not the up-to-date,
until they solve their forward compatibility.
