From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kvmtool: Init at 0.20200424
Date: Tue, 28 Apr 2020 22:36:01 +0000
Message-ID: <86174.c620891291@nixpkgs.nixlore.dev>
In-Reply-To: <86174@nixpkgs.nixlore.dev>
References: <86174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86174#issuecomment-620891291
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I notice that this is failing on aarch64 because it can't find `libfdt` from `dtc`.  I don't have aarch64 to test on, but the same mechanism is used to look for zlib, and it also cannot find zlib.  My attempts to get a meaningful error message out of `try-build` resulted in `cannot find -lz` along with `cannot find -lc`, which suggests that something about dependency detection is quite broken.

So this is not ready to merge.  I'll sort this out and try again later.

Thank you, Mic92, for the review.
