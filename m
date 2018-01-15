From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages: enforce python-modules path
Date: Mon, 15 Jan 2018 12:23:19 +0000
Message-ID: <33725.c357668440@nixpkgs.nixlore.dev>
In-Reply-To: <33725@nixpkgs.nixlore.dev>
References: <33725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33725#issuecomment-357668440
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I reverted the awscli and aws_shell changes so the only remaining thing is that path-enforcing function for python-modules.nix. I don't care a lot of this PR so I might just close it.

> The part that maybe creates more confusion is the ${name} and the omission of a path. Is the name the pname? What if that suddenly does not work because the pname starts with capital letter and the folder does not. And where does it get the expression from?

The `name` is actually a relative path to the python-module. I expect most of the times it will match the `pname` but it's not necessary.
