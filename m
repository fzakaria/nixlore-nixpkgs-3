From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chroot environments have no `/usr/bin/env`?
Date: Sun, 08 Feb 2015 13:21:36 +0000
Message-ID: <6227.c73410536@nixpkgs.nixlore.dev>
In-Reply-To: <6227@nixpkgs.nixlore.dev>
References: <6227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6227#issuecomment-73410536
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wmertens, I feel it's important that well-written portable scripts can run in a Nix build environment without the need for patching. The path `/bin/sh` makes this possible for Bourne shell scripts. But how do you run an interpreter other than `sh`? The universally accepted way to accomplish that is `/usr/bin/env bash`, for example, and this is considered a well-written portable script, IMHO. So it should run in a Nix build environment without patching!

Another problem is that people use the `/usr/bin/env interpreter` approach in scripts, too, that are generated programatically to be run later, and `patchShebang` cannnot fix those cases because the time the hook runs the script doesn't exist yet. In fact, I just have build failures in a Haskell library which did precisely that: it wrote a script and ran it (using the `/usr/bin/env` trampoline). The only way to make that program work is to patch the Haskell source code. That sucks, IMHO. I don't see what advantages the absence of `/usr/bin/env` provides us with -- but I see the disadvantages, namely the fact that I as a maintainer have to put extra work into making code work that otherwise functions just fine on NixOS.
