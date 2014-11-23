From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Nvidia drivers update
Date: Sun, 23 Nov 2014 08:48:24 +0000
Message-ID: <5070.c64110933@nixpkgs.nixlore.dev>
In-Reply-To: <5070@nixpkgs.nixlore.dev>
References: <5070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5070#issuecomment-64110933
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I slightly misread the diff of support between current short and long. Next to the download there's a tab with a list of supported HW (the release announcement only contains incremental changes). The diff I got is https://gist.github.com/vcunat/a2d5a510308403571fc1 (unfortunately gists don't have a good highlight of similar lines). The long-lived branch does claim a few additional models, such as 810M, GT 710 and GT 705, presumably because it's a more recent release, but the short-lived one claims models from the 900 Series, including that 980M (I overlooked that before, I'm sorry).

In light of this, it makes sense that higher version numbers should add support for newer HW (and maybe drop support for older HW), so I would probably choose highest stable version for master.

As for beta, we tend to avoid pre-release stuff in master/unstable. ATM the HW support is probably very similar to short-lived, only some features are missing (and probably some bugs, too).

> What is the actual method of distinguishing between release and unstable? I.e. how do adjust the nix expressions to apply only in a certain branch?

We just commit different things into different branches. I would also make a comment next to the version number to explain what versions are chosen and why.
