From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python package hook to add /include/pythonx.x/ in NIX_CFLAGS_COMPILE
Date: Thu, 06 Jul 2017 09:52:17 +0000
Message-ID: <26719.c313350933@nixpkgs.nixlore.dev>
In-Reply-To: <26719@nixpkgs.nixlore.dev>
References: <26719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26719#issuecomment-313350933
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was trying to compile libboost 1.48 (with nix-build) which failed on `#include <Python.h>`. This header is exposed by the python derivation in the path `include/python2.7/Python.h`. `gcc` was not able to find it to compile the libboost because it only looks in /include/ to generate its `-I` argument.

I now use the libboost from nix so I'm no longer impacted by this problem.

Thanks to have close this issue and sorry about my reponse delay.
