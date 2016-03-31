From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: add openssh as a runtime dependency
Date: Thu, 31 Mar 2016 18:21:31 +0000
Message-ID: <14207.c204063827@nixpkgs.nixlore.dev>
In-Reply-To: <14207@nixpkgs.nixlore.dev>
References: <14207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14207#issuecomment-204063827
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `OpenSSH`, however, is an optional dependency for `git`

Yep, that's the sort of thing I was trying to push with my deferred derivations feature request.

> Furthermore, git cares very little about which particular version of OpenSSH it's given, it works with pretty much any functional ssh binary

That's true of a huge amount of software in Nix. Most of our software cares very little about which version of `gcc` compiled their ancestor dependencies, but in theory at least it _could_ make a difference so we are conservative and create the strong linkage.

> Every time a dependency can be omitted from the closure, someone will have a legitimate case for omitting it

I agree, but on average we also like to avoid knobs as it causes exponential blowup in the number of combinations of things. How many other things do we go out of way to look for in `$PATH`, other than the ticket I linked to?

I'm still not seeing a very compelling case for making this thing special and implicit. I get your #2 concern but I think that's best addressed with deferred derivations (which alas don't exist yet), rather than intentionally introducing runtime nondeterminism.
