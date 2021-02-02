From: "TikhonJelvis" <TikhonJelvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R arrow package
Date: Tue, 02 Feb 2021 03:19:41 +0000
Message-ID: <81761.c771323855@nixpkgs.nixlore.dev>
In-Reply-To: <81761@nixpkgs.nixlore.dev>
References: <81761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81761#issuecomment-771323855
X-GitHub-Login: TikhonJelvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay. I am trying to fix this.

Last time I tried, I was held up because the R library was at version 1.0.0, but the Arrow C++ library in Nixpkgs was 2.0.0. To fix that, I opened #108268 so that the R Arrow package was brought up to 2.0.0. I had to focus on other things after that got merged; in the meantime, the Arrow C++ library in Nixpkgs got upgraded to 3.0.0.

I had a fix working locally based on @Zhen-hao's examples, but it fails to build now. I'm pretty sure it's because of the 2.0.0 vs 3.0.0 version mismatch.

What's the best way to proceed? Should I do another CRAN/etc version bump? Is there some lighter-weight way to only upgrade the R Arrow package? Is there a way to point the R package at an older version of the Arrow C++ library? Going forwards, if the C++ library has breaking releases relatively often, would we need to bump the entire R package set often to keep them in sync? Does bumping the R package set more often create an undue maintenance or testing burden?

Would love some advice from somebody more experienced with Nixpkgs and the R package system in particular. @peti or @SuperSandro2000?
