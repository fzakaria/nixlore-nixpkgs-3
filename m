From: "martinvahi" <martinvahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs Upstream Dependencies are Offline or Their Declared hash Differs from Actual hash
Date: Sat, 21 Nov 2015 21:00:27 +0000
Message-ID: <11177.c158680413@nixpkgs.nixlore.dev>
In-Reply-To: <11177@nixpkgs.nixlore.dev>
References: <11177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11177#issuecomment-158680413
X-GitHub-Login: martinvahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my AMD64:
```
ts2@linux-0fiz:/nix$ nix-instantiate '<nixpkgs>' -A hello
error: file ‘nixpkgs’ was not found in the Nix search path (add it using $NIX_PATH or -I)
```
The whole excerpt:
```
ts2@linux-0fiz:/nix$ nix-env version
error: no operation specified
Try ‘nix-env --help’ for more information.
ts2@linux-0fiz:/nix$ nix-env --help
No manual entry for nix-env
ts2@linux-0fiz:/nix$ uname -a
Linux linux-0fiz 3.16.7-29-desktop #1 SMP PREEMPT Fri Oct 23 00:46:04 UTC 2015 (6be6a97) x86_64 x86_64 x86_64 GNU/Linux
ts2@linux-0fiz:/nix$ nix-instantiate '<nixpkgs>' -A hello
error: file ‘nixpkgs’ was not found in the Nix search path (add it using $NIX_PATH or -I)
ts2@linux-0fiz:/nix$ which nix-env 
/home/ts2/inst/nix/bin/nix-env
ts2@linux-0fiz:/nix$ date
Sat Nov 21 22:56:31 EET 2015
ts2@linux-0fiz:/nix$ hello
Hello, world!
ts2@linux-0fiz:/nix$ which hello
/home/ts2/.nix-profile/bin/hello
ts2@linux-0fiz:/nix$
```
I do not want to sound unproductive here, but my current impression, specially if combined with [11018](https://github.com/NixOS/nixpkgs/issues/11018), is that the Nix packaging system is pretty old and mature project, a lot of very smart people have put a lot of work into it, but for some weird reason the end result is terribly unstable. One thing is to be mistaken at the design, architecture of things and as little as I know the Nix package manager, the architecture side has had a lot of thought put into it. Therefore I suspect that something must be really wrong with the way the implementation side is socially organized. Otherwise it just would not be possible that there is a flaw after flaw, failure after failure and all of that after some novice guy like me, who does not even know how to cleverly construct any corner cases, just slightly "touches" the application. And all of that while the architecture seems to be really beautiful and a lot of very smart people have done a lot of hard work on the project. I suspect that unless the social root of the implementation failures is found out, the project will be a wreck.

May be the different regions of the project have not been compartmentalized enough. The separation of package collection and the core application seems to be a good start, but it seems to me that some quality control of the core application seems to be missing. May be people commit before running all tests or may be the test suite does not cover enough cases.
