From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl: include Intel's libiomp.so in the MKL RPM unpack
Date: Wed, 19 Dec 2018 20:27:19 +0000
Message-ID: <52543.c448732791@nixpkgs.nixlore.dev>
In-Reply-To: <52543@nixpkgs.nixlore.dev>
References: <52543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52543#issuecomment-448732791
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CC @FRidh @costrouc @markuskowa @veprbl @matthewbauer 

I've tested this with numpy, numexpr, scipy and pandas, and it appears to work without issue, and without requiring env vars or setup hooks, which means usages outside of nix builds work.  @tbenst I have not tried it with `julia`, but I suspect it should resolve your issue mentioned in the previous PR.

This takes the runtime package up from 655MB to 663MB, which is relatively minor; since it's not distributed by Hydra it should not cost the common nix infra anything, and for users it'll mean the package works out of the box, while still allowing for the LLVM `openmp` override if users want to use as much FOSS as possible.
