From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: Apply patches from 2.30 branch
Date: Thu, 24 May 2018 20:26:44 +0000
Message-ID: <41042.c391848291@nixpkgs.nixlore.dev>
In-Reply-To: <41042@nixpkgs.nixlore.dev>
References: <41042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41042#issuecomment-391848291
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can also keep that PR unmerged and get it merged only if there are really other packages with the same problem.
It's possible that it's just happening to dmd or programs build with dmd as I suspect the binary generation of dmd to be a little bit strange.

As of now I suspect that tilix isn't building because of this problem but that can be easily verified.
I would say we keep that PR lingering for now and close it if 2.31 is available or we really see that there are many packages suffering from this problem.
If the problem really exists with tilix it can be easily worked around by putting dontStrip = true into the gtkd package.
AFAIR there are not more libs build by dmd than gtkd.
If someone strips D libs build with dmd manually we would still have a problem though but I could live with that for unstable till 2.31 is released.
