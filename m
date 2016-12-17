From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Crazy idea: run ShellCheck on scripts, mkDerivation, runCommand, etc.
Date: Sat, 17 Dec 2016 20:05:48 +0000
Message-ID: <21166.c267783838@nixpkgs.nixlore.dev>
In-Reply-To: <21166@nixpkgs.nixlore.dev>
References: <21166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21166#issuecomment-267783838
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the idea, and use shellcheck on all my builders. One difficulty (I think) is writeScript and mkDerivation and friends can't depend on shellcheck, because it is too complex and itself requires too many dependencies. Ie: a bootstrapping problem.
