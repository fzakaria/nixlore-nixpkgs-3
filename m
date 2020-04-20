From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add BLAS/LAPACK switching mechanism
Date: Mon, 20 Apr 2020 15:47:35 +0000
Message-ID: <83888.c616639477@nixpkgs.nixlore.dev>
In-Reply-To: <83888@nixpkgs.nixlore.dev>
References: <83888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83888#issuecomment-616639477
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change is really in need of documentation. From looking at the sources it is not clear to me how this works: how do I tell in the inputs that I want a blas with the LP64 or the ILP64 interface?
With the top level attributes `openblasCompat` and `openblas` this was pretty clear.
Note that providing the wrong version here may break a package quietly as the Fortran compiler has no way of telling that if it has the right version of the blas/lapack libs (it will show at run-time and either crash if it does not match or give wrong results).
I also recommend to rename the flag `is64bit` to `isILP64`. This would be much more clear. `64bit` is ambiguous as it could easily be mistaken for a property of the CPU architecture.
