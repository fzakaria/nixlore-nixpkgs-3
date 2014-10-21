From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra serves GHC 7.8.x binaries for Darwin that contain a broken Haddock executable
Date: Tue, 21 Oct 2014 21:12:15 +0000
Message-ID: <2689.c59999606@nixpkgs.nixlore.dev>
In-Reply-To: <2689@nixpkgs.nixlore.dev>
References: <2689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2689#issuecomment-59999606
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti GHC is built with 3 stages. One of those stages builds GHC 7.4 which I suspect uses ancient Haddock, which is somehow copied in. What's interesting is that this doesn't happen when building locally.

I've tried digging into the Hydra build logs but it's pretty hard to tell exactly what's going on.

I think people want Hydra's GHC to be cleared or blacklisted so that a broken GHC isn't used at all. Having no prebuilt cache is preferable to a broken one. Sadly, I think the people who care about this don't have the power to do that part.
