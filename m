From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sudo: preserve $MODULE_DIR
Date: Sat, 27 Dec 2014 21:46:37 +0000
Message-ID: <5466.c68191127@nixpkgs.nixlore.dev>
In-Reply-To: <5466@nixpkgs.nixlore.dev>
References: <5466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5466#issuecomment-68191127
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm, that kind of $MODULE_DIR "hacking" sounds unsafe to me; loading a module not built for exactly the right kernel might crash the system. If you're at all able to load it :-)
> 
> If $MODULE_DIR isn't allowed in sudo, I don't see who will have use of it. If modprobe has to work without $MODULE_DIR (both on LSB-distro and NixOS), there is no point in leaving that extra code path there. The way I see it now, given the expressed concerns, the $MODULE_DIR patch should be dropped from modprobe and be changed to check /lib/modules/ and /run/booted-system/[...].

Not really.

We can have multiple module trees built for exactly the same kernel 
image but with different out-of-tree module packages added. sysdig, aufs
and VirtualBox provide examples of out-of-tree module packages.

You may want to use a module tree which is neither from your 
booted-system (because it was minimalistic for kernel testing reasons)
nor your current-system (because, for example, you were preparing for 
a kernel update). Some intermediate system generation may have a module
tree with some needed module for you specific kernel build.

> @7c6f434c: Is that a clear "no" for this PR from your side?

For the sudo pasthrough of MODULE_DIR — yes, although I may have missed
some way to fix it. Maybe only enable this when no limited sudo
permissions are set for any account.

> (I'm still not convinced this is a real security issue, so I'll probably run with this change locally until the modprobe patch gets fixed.)

If you have no accounts with limited sudo, it is not a real issue for
you.
