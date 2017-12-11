From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [WIP] makeWrapper: Use case not elif-chaining, and other cleanups
Date: Mon, 11 Dec 2017 14:55:07 +0000
Message-ID: <32552.c350747238@nixpkgs.nixlore.dev>
In-Reply-To: <32552@nixpkgs.nixlore.dev>
References: <32552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32552#issuecomment-350747238
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's the third time I see someone trying to replace that big if-else with a switch-case (one of them was mine)!

This is a critical part of the system and causes a mass-rebuild so brace yourself for an extra level of scrutiny. Nowadays we have better tooling available (thanks @grahamc!) so maybe it will finally get in.

Can you split the PR into multiple commits? Right now all the changes are squashed which makes it hard to understand the motivations.

I think we should start using ShellCheck on those scripts. Here is the current output:
```
In pkgs/build-support/setup-hooks/make-wrapper.sh line 1:
# Assert that FILE exists and is executable
^-- SC2148: Tips depend on target shell and yours is unknown. Add a shebang.


In pkgs/build-support/setup-hooks/make-wrapper.sh line 74:
                if test "$p" = "--suffix"; then
                         ^-- SC2154: p is referenced but not assigned.
```
