From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: Regenerate
Date: Fri, 07 Dec 2018 16:26:24 +0000
Message-ID: <51613.c445286050@nixpkgs.nixlore.dev>
In-Reply-To: <51613@nixpkgs.nixlore.dev>
References: <51613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51613#issuecomment-445286050
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I can see the builds for `azure-cli` were successful some weeks ago: https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.azure-cli.x86_64-linux/all

It seems as shortly after the succeeding build most of the node packages have been moved to NodeJS 10 by default (25d6dc99bba6), so I guess it's worth a try building this against Node 8 again (which is IMHO out of scope here though).

I'd propose to do the following:

* marking `quassel-webserver`, `meguca` and `azure-cli` as broken and merge this (the rest seems fine).
* file a new patch (I could do this as well unless one of you wants to take over) where I try to get `azure-cli` building with NodeJS 8 for now. The package itself is deprecated and should be replaced with [a python-based azure-cli](https://github.com/azure/azure-cli) in the long term (IIRC some folks wanted to work on this), until then I'd prefer to have at least the old version support as it doesn't seem dead yet (at least as long as we don't have security-related concerns)
