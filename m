From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] rustPlatform: increase build-speed of `checkPhase` for rust-packages
Date: Sat, 09 May 2020 12:33:10 +0000
Message-ID: <82342.c626169223@nixpkgs.nixlore.dev>
In-Reply-To: <82342@nixpkgs.nixlore.dev>
References: <82342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82342#issuecomment-626169223
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Ma27 I can't create jobsets but I think @vcunat can

Oh, I didn't know. I blindly assumed you had those permissions as well due to your hard work on the staging-workflow, sorry for the noise then!

> I can do that. Maybe first base this on a commit that has lots of binaries (and few failures), so you can run Hydra comparisons more easily?

It seemed pretty fine the last time I rebased onto staging :) 

>  And I assume x86_64-linux suffices and nixpkgs type (i.e. without OS tests)?

Yes. While I obviously tested the functionality of several packages, I wouldn't expect notable differences in the behavior since this is an optimization that applies to the `checkPhase`.

I also think that it's sufficient for now to only build on `x86_64-linux`: at least `aarch64-linux` is actually pretty well-tested since I originally developed this with the community-builder since it has way more resources than my personal build infra :)
