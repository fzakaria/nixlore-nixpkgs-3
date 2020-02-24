From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_5.compiler-rt: fix for glibc bump using upstream fix
Date: Mon, 24 Feb 2020 19:37:42 +0000
Message-ID: <80124.c590511250@nixpkgs.nixlore.dev>
In-Reply-To: <80124@nixpkgs.nixlore.dev>
References: <80124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80124#issuecomment-590511250
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ZHF: #80379 This would fix https://hydra.nixos.org/build/113047930/nixlog/1

Differences between this and #80381:
* This can apply both the new patch and sanitizers-nongnu.patch when isMusl is set.  Both of these patches remove the troublesome `#include <sys/ustat.h>` line.  #80381 applies only one or the other, because I expected trying to remove it twice would fail.
* This PR applies the patch only when `stdenv.hostPlatform.libc == "glibc"`.  #80381 applies it more broadly -- whenever !isMusl.

I defer to more knowledgeable folks about which is better, or if any of this matters.  I'm just trying to get the Hydra build more green.
