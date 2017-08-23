From: "gdonval" <gdonval@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Libsigsegv-2.11 tests fail / cannot compile nix default environment
Date: Wed, 23 Aug 2017 13:35:38 +0000
Message-ID: <28464.c324333353@nixpkgs.nixlore.dev>
In-Reply-To: <28464@nixpkgs.nixlore.dev>
References: <28464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28464#issuecomment-324333353
X-GitHub-Login: gdonval
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I could fix it... My C is not good but that case was easy enough.

I just had to change `src/signals.h`:
```
21c21
<   { int var; var = SIGSEGV; { body } }
---
>   { int var; var = SIGSEGV; { body } var = SIGBUS; { body } }
```
But this is where I need you: how can I apply that patch conditionally with host kernel number in `Nix`?

Also please keep in mind that this is occurring while **bootstrapping** `stdenv`: this must be an automated default.
