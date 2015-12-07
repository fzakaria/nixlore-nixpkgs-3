From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Idris won't find libgmp when linking compiled binaries
Date: Mon, 07 Dec 2015 18:35:02 +0000
Message-ID: <10450.c162617141@nixpkgs.nixlore.dev>
In-Reply-To: <10450@nixpkgs.nixlore.dev>
References: <10450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10450#issuecomment-162617141
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That seems okay to me. Idris doesn't want to hard-code the path of the compiler so that any C compiler can be used, which is reasonable.

Reflecting on this, I think the proper way to do this in nixpkgs would
be to rename `idris` to `idris-no-deps`, and make

```
idris = wrapAThing idris-no-deps {
   path = [ gcc ];
   lib  = [ libgmp ];
};
```

This way everyone gets happy: those who want

```
environment.systemPackages = [ idris ];
```

to just work, and those who want to customize it.
