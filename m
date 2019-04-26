From: "psychon" <psychon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Awesome Window Manager appends same options to command line upon restarts
Date: Fri, 26 Apr 2019 05:48:40 +0000
Message-ID: <60229.c486934110@nixpkgs.nixlore.dev>
In-Reply-To: <60229@nixpkgs.nixlore.dev>
References: <60229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60229#issuecomment-486934110
X-GitHub-Login: psychon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AwesomeWM restarts via `execvp(argv[0], argv)`. In NixOS, `wrapProgram` is used to generate a wrapper around the real binary. `wrapProgram` calls `makeWrapper` with `--argv0 '$0'`. I guess this is what makes awesomeWM run the wrapper again on restart. Without this `--argv0`
1. awesomeWM would directly restart itself instead of the wrapper, I think.
2. the output in tools like `top` would change, showing the real binary instead of the wrapper as the command being run (this could be an unintended side effect of dropping the `--argv0` argument).
