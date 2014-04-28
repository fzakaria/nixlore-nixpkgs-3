From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide ghcHEAD which is actually closer to HEAD
Date: Mon, 28 Apr 2014 21:05:42 +0000
Message-ID: <2428.c41613484@nixpkgs.nixlore.dev>
In-Reply-To: <2428@nixpkgs.nixlore.dev>
References: <2428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2428#issuecomment-41613484
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version you've packaged doesn't compile:

```
compiler/simplCore/CoreMonad.lhs:835:10:
    Non type-variable argument in the constraint: MonadPlus IO
    (Use -XFlexibleContexts to permit this)
    In the context: (MonadPlus IO)
    While checking an instance declaration
    In the instance declaration for `A.Alternative CoreM'

compiler/simplCore/CoreMonad.lhs:841:10:
    Non type-variable argument in the constraint: MonadPlus IO
    (Use -XFlexibleContexts to permit this)
    In the context: (MonadPlus IO)
    While checking an instance declaration
    In the instance declaration for `MonadPlus CoreM'
```
