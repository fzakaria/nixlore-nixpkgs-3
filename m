From: "dmalikov" <dmalikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add haskell-lambdabot
Date: Mon, 16 Jul 2012 20:34:33 +0000
Message-ID: <49.c7018180@nixpkgs.nixlore.dev>
In-Reply-To: <49@nixpkgs.nixlore.dev>
References: <49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49#issuecomment-7018180
X-GitHub-Login: dmalikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried to add some packages from dependencies. And get some error with `nix-build` now:

```
Building lambdabot-4.2.3.2...
Preprocessing executable 'lambdabot' for lambdabot-4.2.3.2...

…

Plugin/Activity.hs:18:10:
    Illegal instance declaration for `Module
                                        ActivityModule ActivityState'
      (All instance types must be of the form (T a1 ... an)
       where a1 ... an are *distinct type variables*,
       and each type variable appears at most once in the instance head.
       Use -XFlexibleInstances if you want to disable this.)
    In the instance declaration for `Module ActivityModule ActivityState'
builder for `/nix/store/55anx2s77wd4zv9pz9bbyfi3i832573z-haskell-lambdabot-ghc7.4.1-4.2.3.2.drv' failed with exit code 1
error: build of `/nix/store/55anx2s77wd4zv9pz9bbyfi3i832573z-haskell-lambdabot-ghc7.4.1-4.2.3.2.drv' failed
```
