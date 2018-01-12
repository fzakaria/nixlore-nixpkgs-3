From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-zsh-completions: 0.3.6 -> 0.3.7, nix-bash-completions: 0.6.1 -> 0.6.2
Date: Fri, 12 Jan 2018 20:10:54 +0000
Message-ID: <33595.c357341797@nixpkgs.nixlore.dev>
In-Reply-To: <33595@nixpkgs.nixlore.dev>
References: <33595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33595#issuecomment-357341797
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So..if we backport #32534, f79d6991, and this, things will be good?

There's https://github.com/NixOS/nixpkgs/issues/33704 where the completion script have a name which isn't picked up by the lazy loading (relevant PR: https://github.com/NixOS/nixpkgs/pull/33717). Doing a quick search of of nixpkgs the package `memo` have the same problem.

> (I think you're saying grabbing the commit without #32534 would be rather bad for startup performance, right?)

Yeah.

> Is there a reason to wait to do this?
(Needs more testing, breaking change?)

Apart from the issue with `taskwarrior` and `memo` not that I know of, though there might be other packages which use a non-standard name for the completion script which escaped my quick search. So to not break anything we would need to backport fixes for `taskwarrior` and `memo` too.
