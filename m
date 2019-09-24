From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.emacs: fx: do not set EDITOR = [ ]
Date: Tue, 24 Sep 2019 16:43:30 +0000
Message-ID: <69318.c534644241@nixpkgs.nixlore.dev>
In-Reply-To: <69318@nixpkgs.nixlore.dev>
References: <69318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69318#issuecomment-534644241
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And BTW, I was wrong about how 64b4a24 fixed stuff. Since language is lazy & declarative - checker & solver needs to uwrap the tree into the strictly constantly reproducible stateless form. And `optional` referring to the same thing it returns value to - creates a recursive unsolvable loop, which in lazy declarative pure language can not be solved.

In Haskell it would be:
```haskell
x = x + 1
```

That is why `mkIf` was created in the first place - it changes the variable value to the set of special form that does not states value directly at the moment, properly evaluates lazily later, during execution, which moves the evaluation to level down, allowing to solve the lazy loop paradox by doing a part of type and evaluation checking dynamically in the run time.
Something in that area.
