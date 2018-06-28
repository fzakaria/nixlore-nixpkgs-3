From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document what .cc means
Date: Thu, 28 Jun 2018 11:56:15 +0000
Message-ID: <20270.c401009875@nixpkgs.nixlore.dev>
In-Reply-To: <20270@nixpkgs.nixlore.dev>
References: <20270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20270#issuecomment-401009875
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree. "CC" env var is the standard Makefile thing that points to the "C Compiler" executable for this system. Seems pretty obvious to me.

That part is clear, please see the issue description for what the confusing bits are:

> Project doesn't build when `gcc5` is added to `build-depends` but `gcc5.cc` isn't

> why does adding gcc5.cc ensure that my binary links correctly against libstdc++.so?

> `gfortran.cc`

None of these things make sense from the classic Makefile CC env var perspective. Further, clasically `CC` describes an _executable_ (e.g. `CC=/usr/bin/cc`).

And as @edolstra said above,

> `gfortran.cc` does mean the unwrapped compiler package

which is definitely not something that's explained by the Makefile convention of calling the C compiler executable `CC`.

So in summary, `nixpkgs` clearly has some concrete ideas and naming conventions. Those should be documented.
