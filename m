From: "zhou13" <zhou13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python: can not use imperatively installed packages as libraries
Date: Tue, 24 Nov 2015 12:20:07 +0000
Message-ID: <10597.c159250967@nixpkgs.nixlore.dev>
In-Reply-To: <10597@nixpkgs.nixlore.dev>
References: <10597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10597#issuecomment-159250967
X-GitHub-Login: zhou13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least `nix-shell -p` does not solves my problem.  As a PhD student, I need to use a lot of python science libraries to handle data.  I just hope I can use python as a calculator conveniently!
I found it unfair that `$PATH` is supported by NixOS but python library is not.  I read all the discussion and I still do not understand why I cannot have a working `numpy` just like bash. 

> TL;DR: the general reason against this is that you add (impurely) things to scope, which isn't always a good thing.

The same argument applies to bash.  Why you support impurely `bash` in 'nix-env' but not python packages?

> Would all python stuff would now magically "see" what you have in your profile?

That is exactly what we want. (but not all python stuff, just the common packages and their dependency that we asked)

> What would happen if it would now have multiple different versions of the same things in scope (e.g. built with a differently configured python)?

A sane person will not pull two same libraries into his profile.  Maybe we can give a conflict warning/error message under such a abnormal case?

> On a standard distro all versions on a system are "kept consistent" but with nix we impose no such restrictions, and some packages don't handle well if you attempt to plug-in "incompatible versions".

This does not mean that `nix-env` cannot be supported for python libraries.

>  We do offer alternatives, like using python.buildEnv which is declarative alternative to nix-env imperative installation. They both install packages into an user environment.
> I really recommend using nix-shell -p pythonPackages.django and you'll get a shell with $PYTHONPATH set.

I don't like to type `nix-shell -p` every time I open a new shell.

In addition, according to my understanding, `nix-shell -p` also does not solve the problem when I need both `python2.numpy` and `python3.numpy` at the same time. So does `python.buildEnv`.
