From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra build failure is not reproducible with sandbox (missing latex package)
Date: Sat, 03 Feb 2018 21:05:10 +0000
Message-ID: <34387.c362854274@nixpkgs.nixlore.dev>
In-Reply-To: <34387@nixpkgs.nixlore.dev>
References: <34387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34387#issuecomment-362854274
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since we don't have any better ideas, I added a bit of debug output to the build:
- print all files in the giac with their modified timestamp before installing
- `strace` giacs `make install` call (better than tracing the whole build, but will probably still generate a lot of output)
I'm currently running that to get a successful sample. @pbogdan, do you think you can reproduce the `giac` failure with that branch[1]?

I'm focussing on giac since I suspect finding the cause of that one will also solve the others. Or is there some error you can more reliably reproduce so that we can focus on that one instead?

[1] https://github.com/timokau/nixpkgs/tree/sage-debug
