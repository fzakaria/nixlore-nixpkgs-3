From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [RFC] nixpkgs/tests: create nixos-independent PoC tests
Date: Sun, 15 Jul 2018 21:05:09 +0000
Message-ID: <36842.c405118287@nixpkgs.nixlore.dev>
In-Reply-To: <36842@nixpkgs.nixlore.dev>
References: <36842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36842#issuecomment-405118287
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> >- they are recommended in the current issue template and should be automated. They already are executed in an automated fashion by @r-ryantm and this is an opportunity to make that universal
> 
> Well, they do require some judgement as recommended and as done by the update bot.

Yes we will still need to customize that. Make it possible to overwrite which binary should respond to which flag with which exit code / output. But we should be able to provide sane defaults (exit code 0 to --help? @ryantm could probably help with the details). Then we would have to decide weather to make that opt-in or opt-out.

> I have _some_ as examples in the PR; I probably want to see a list of the checks you propose to make available.

I'd say pretty much exactly what your current `check-executables.nix` does.

> Also, where it should live? I dunno, build-support?

I think `tests` makes sense. But `build-support` is fine too. Thats just details.

> >- they provide clear value right now
> 
> I think for the, to provide value we need some clear scheme with some flexibility
> 
> Possible options: 
> * exits with 0, exits with 0–k code, in particular: exits with 0–126 code (non-signal exit)
> * started with no arguments, started with --help, started with --version
> * prints something, prints at least/at most N lines, prints something that includes the version of the package
> * all, at least one, all but a known list, just in a known list

Yes, those are defaults we should decide on in that PR. Probably best to start really simple: "`--help` exists 0?" and go from there.

> Which do we want? Would it be too heavy for bash if we implement all? For Python?

We could just as well implement that with python. Although for passing arguments to command line tools and checking their exit code, python is probably more clumsy than bash. It'd work though.
