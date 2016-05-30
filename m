From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tox package broken
Date: Mon, 30 May 2016 14:10:00 +0000
Message-ID: <15224.c222500557@nixpkgs.nixlore.dev>
In-Reply-To: <15224@nixpkgs.nixlore.dev>
References: <15224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15224#issuecomment-222500557
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, a writedown of what happens and why the interaction tox<>virtualenv breaks on nix
1. tox binary starts via wrapper, pythonpath is set
2. tox runs pip without isolation, pip sees nix packages due to the tox virtualenv packages and will not "reinstall" them
3. tox ruins test commands with environment isolation, the nix pacakges used by tox are not there, things break

in order to properly fix, the tox script, should instead of being a shell wrapper, use python, add directly to site
and not touch the environment

also all "python executable" packages that do not invoke sub-processes should probably do the same
