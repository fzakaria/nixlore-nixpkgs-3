From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Preserve environment variables from base image in Docker buildImage
Date: Thu, 25 Mar 2021 22:05:08 +0000
Message-ID: <50690.c807584641@nixpkgs.nixlore.dev>
In-Reply-To: <50690@nixpkgs.nixlore.dev>
References: <50690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50690#issuecomment-807584641
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @nrdxp -- actually, after making this PR I ended up doing a more extensive refactor of the Docker stuff. I've been using my fork ever since but I always meant to rebase it on Nixpkgs and see if the community was interested.

You can see what it looks like [here](https://github.com/thomasjm/nixpkgs-docker). Highlights include moving large shell scripts into their own files, adding a test suite, fixing various bugs, adding a couple new options, and improving support for multi-layered images (including what this PR does for all of the config fields). 

EDIT: oh and it also stores images as unzipped by default, similar to how the `streamLayeredImage` function which was added later works -- this makes it much more performant to do multi-layer stuff because layers can refer to other layers with symlinks rather than doing big copies and zips.

I know there's been some divergence from the main Nixpkgs, but would you be interested in some of this stuff?
