From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [RFC] nixpkgs/tests: create nixos-independent PoC tests
Date: Mon, 16 Jul 2018 12:20:24 +0000
Message-ID: <36842.c405229429@nixpkgs.nixlore.dev>
In-Reply-To: <36842@nixpkgs.nixlore.dev>
References: <36842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36842#issuecomment-405229429
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 18-07-15 14:16, Michael Raskin wrote:
> >> Also, where it should live? I dunno, build-support?
> >I think `tests` makes sense. But `build-support` is fine too. Thats just details.
> 
> Well, /tests might have bad luck, especially as it doesn't test anything.

I don't understand that point. Of course it tests something?

I would imagine the "infrastructure" and defaults to live in `tests` and the per-package customization in the per-package directory (following "tests close to source").

> >We could just as well implement that with python. Although for passing arguments to command line tools and checking their exit code, python is probably more clumsy than bash. It'd work though.
> 
> I think we need to implement _some_ customisation from the beginning (so my question is which options and how we want to customise).

Again, I think @ryantm probably has some insights here. We might start by manually adding tests to a few packages as an experiment (opt-in). Then maybe a trust-on-first-use-esque principle could be implemented for @r-ryantm. It could execute its binary tests like it does now and then add tests for the ones that pass.

> Implementation options are bash, python and generating trivial bash by nontrivial Nix. Pythong might be better for handling per-executable policies, but it is an extra dependency and yes it might be a bit more verbose for simple option passing.

`check-executables.nix` seems to use the second option and is perfectly fine in my opinion. We could of course switch implementation language if that seems to make sense at a later point -- its just a couple of lines.
