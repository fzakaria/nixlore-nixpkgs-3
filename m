From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init ldc at 1.3.0, fix bootstrap dmd build, fix dtools test, run dmd-testsuite in checkPhase and fix Foundation framework
Date: Fri, 15 Sep 2017 20:07:37 +0000
Message-ID: <28635.c329889053@nixpkgs.nixlore.dev>
In-Reply-To: <28635@nixpkgs.nixlore.dev>
References: <28635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28635#issuecomment-329889053
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Thank you for merging.

I saw that Hydra still isn't able to build the bootstrap dmd compiler. (https://hydra.nixos.org/build/61091111)
I looked into it and the problem is the getpwnam_r C lib call (https://linux.die.net/man/3/getpwnam_r) in https://github.com/dlang/phobos/blob/v2.067.1/std/path.d#L2991 .
This function returns the proper home directory for a given user but on Hydra this directory for user root is not "/root" but "/build" which is not standard.
The problem is that "/root" is expected in the unittest of dmd/phobos and so the build fails.

The problem can be reproduced on other machines if the home directory for user root is changed to something different. e.g.: `usermod -m -d /build root`

Now the question is if it is possible to fix the home directory for the root user on Hydra. I think this would be the cleaner configuration as "/root" is the default on Linux systems.
