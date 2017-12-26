From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc: maintenance update and support RHEL 6 -like kernels
Date: Tue, 26 Dec 2017 13:22:36 +0000
Message-ID: <32954.c353968362@nixpkgs.nixlore.dev>
In-Reply-To: <32954@nixpkgs.nixlore.dev>
References: <32954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32954#issuecomment-353968362
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, now I remember why I dropped the attempts.  In bootstrapping, at the point when `glibc` is built, I see no easy way to get any `fetch` of a file with unstable hash (generated tarball or patches).

I now tried also `fetchTarball` wrapped in a fixed-output derivation, but for some reason it always re-fetches even if the fixed-output derivation is in the store already (insufficient laziness?).  BTW, the auto-updating feature got stuck in the meantime (http 503 if I try to unstuck it), though it's hopefully just a transient problem.

I assumed the update part would be the clear one and we may focus on the RHEL patch, but it's the other way.  Unless you bring any idea how to do this without `postFetch` or you bring code adding the necessary stuff to linux boostrapping, I'm merging this as it is in a couple days.
