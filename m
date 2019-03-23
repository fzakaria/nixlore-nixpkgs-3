From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ldc testsuite fails on hydra
Date: Sat, 23 Mar 2019 09:28:05 +0000
Message-ID: <58112.c475854851@nixpkgs.nixlore.dev>
In-Reply-To: <58112@nixpkgs.nixlore.dev>
References: <58112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58112#issuecomment-475854851
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the problem is the update to the new hydra version: https://github.com/NixOS/nixpkgs/pull/57849

I looked into the first problem a little more.
It fails at https://github.com/ldc-developers/phobos/blob/d50920cb2c59ae27fac0c77fa9f91e2414bddd80/std/file.d#L364 which is strange because this is called from https://github.com/ldc-developers/dmd-testsuite/blob/2433d482b1004934f0904ff93b4f3d7be31c6664/runnable/testmmfile.d#L65 but the very same call was already successfully made at https://github.com/ldc-developers/dmd-testsuite/blob/2433d482b1004934f0904ff93b4f3d7be31c6664/runnable/testmmfile.d#L49 .

The failing open call at https://github.com/ldc-developers/phobos/blob/d50920cb2c59ae27fac0c77fa9f91e2414bddd80/std/file.d#L362 is just calling open from the libc (https://linux.die.net/man/3/open).
Maybe the issue can be reproduced by a simple C program trying to open test.tmp in read only mode two times and checking for a positive fd return value both times.
But I don't want to set up hydra. Probably it's better if some hydra developers look into this.

@Ma27 Could you maybe try to reproduce it?
