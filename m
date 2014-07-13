From: "tailhook" <tailhook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] my-env: Support for running command directly by load-env-xxx script
Date: Sun, 13 Jul 2014 20:02:09 +0000
Message-ID: <3254.c48850572@nixpkgs.nixlore.dev>
In-Reply-To: <3254@nixpkgs.nixlore.dev>
References: <3254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3254#issuecomment-48850572
X-GitHub-Login: tailhook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you explain the use case? It seems to me that nix-shell covers what you're now implemented for load-env. Just substitute load-env-xxx mycommand with nix-shell -A xxx --command mycommand.

Ok. Currently I'm building a tiny virtualization stuff that doesn't contain `nix` (so nix-shell, perl and so on) in container, but still needs enviroment to be set. Ideally I would like to have a file with just environment variables, but load-env-xxx works for now.

Apart from that, the following is inconvenient with nix-shell:
- if I want just environment without any stuff installed, which thing should I have for `nix-shell -A` ? It looks like myEnvFun is pretty obvious choice (empty mkDerivation doesn't work AFAIR)
- nix-shell doesn't fix #3254. And I don't thing nix-shell should, because it should be as close as possible to what is happening in real build
- nix-shell doesn't have a prompt with environment name. (however it may be derived from `name` in bashrc)
- nix-shell doesn't allow to override shell used (I prefer zsh). I must always specify --command 'zsh'
- and load-env-\* is convenient that it autocompletes in shell

> Also, what I just realised, is that this change has no documentation. Currently load-env-xxx just loads an environment. Pretty self-explanatory. Making it do more than that, without documentation, feels a bit "hackish". (IMHO, the documentation can be as simple as implementing load-env-xxx -h|--help.)

Well, I think it is still pretty explanatory. Adding `--help` probably means that I need all kinds of argument checking and error reporting, which will make code much longer and more complex (and/or depend on getopt). I would prefer adding this to wiki page explaining `myEnvFun`.

> Yes, you can amend and force push.

Done
