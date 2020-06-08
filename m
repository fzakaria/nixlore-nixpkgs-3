From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pillow: 6.2.1 -> 7.1.2
Date: Mon, 08 Jun 2020 23:45:07 +0000
Message-ID: <77714.c640944814@nixpkgs.nixlore.dev>
In-Reply-To: <77714@nixpkgs.nixlore.dev>
References: <77714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77714#issuecomment-640944814
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this PR was merged prematurely.
> Instead of making a fixup PR (#89588) what should have happened is that the changes from that PR should have been incorporated here _before_ merging.

The PR had been going on for four months. 

There was ample time for others to review. It would have been nice to have some help as this is a major version bump, and I felt like it was disingenuous to @evanjs to draw this PR out any longer. He already put forward some effort to fix some issues in downstream packages, and verified that some of the failures I had with my review were able to build successfully if built individually.

Although breakages are never ideal, you can see there is a lot of noise with broken packages currently. So it's hard to determine what was broken before. 

Even if the tooling improved with https://github.com/Mic92/nixpkgs-review/issues/85 , it's an issue that it took ~4hrs on my 3990X to complete the review, even then, some packages were erroneously failing either due to too high of NIX_BUILD_CORE (E.g. bash-completion fails with NIX_BUILD_CORE=128) or oom issues even with 256GB of ram + 256GB swap.
