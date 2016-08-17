From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: Fixed-point combinator
Date: Wed, 17 Aug 2016 21:32:24 +0000
Message-ID: <17428.c240555650@nixpkgs.nixlore.dev>
In-Reply-To: <17428@nixpkgs.nixlore.dev>
References: <17428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17428#issuecomment-240555650
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not interpreter ?

Well, right now we have `pythonNew.cpython.python.interpreter`. Do you know what each attribute is? :smile: 
Many derivations still use `python`, the actual interpreter, which is in this case `pythonNew.cpython.python`. I hope that eventually we have `python = pythonNew.cpython`, which is then a `interpreter`. When you need the actual interpreter it would then be `python.python`. 

> I had a simple hack implemented in https://gist.github.com/layus/311fb6cb9d6c83dadb1e1522c6caa9ee. I know it only allows to override interpreter.pkgs and not interpreter itself, but it is also quite simple, and does not require naming/exposing the aforementioned set.

It should definitely still be possible to do such overrides within the package set, not being able to is a bug! (There are still plenty issues with this.) If you do need to override the interpreter you will inevitably get a new package set in which case you can use what I wrote.
