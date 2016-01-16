From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Emacs package updates
Date: Sat, 16 Jan 2016 18:45:54 +0000
Message-ID: <12410.c172245185@nixpkgs.nixlore.dev>
In-Reply-To: <12410@nixpkgs.nixlore.dev>
References: <12410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12410#issuecomment-172245185
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this is okay, especially considering the ease with which one could just copy the package expression to `emacs-packages.nix` in case one is not okay with MELPA's decision on a particular package.

It's not OK with me, because I have to keep regenerating the package set until I get one run where all the packages are available. If a single server times-out, I have to restart the whole run, which takes about an hour. This wasn't a problem when I was generating JSON because I could parse the JSON and keep old packages, but I need to generate Nix expressions directly because it's faster and Nix's JSON parser is wonky.

> Which only means you're running from an SSD or a high speed RAID.

I'm running all these tests on my single-disk, 7200 rpm spinning-drive machine. On my laptop (SSD) everything is so fast it's meaningless.

> I'm pretty sure that parsing fairly huge files into ASTs (with an efficient memory allocator) and not evaluating those is much cheaper than walking kernel and disk structures (especially when seeking is not cheap).

I posted the data above that invalidates this assumption. I think you are underestimating the decades of work that has gone into optimizing filesystems compared to the small amount of work that has gone into optimizing Nix. Obviously there is a cost, but the cost _is_ less that you are saying.

> will this fix any of the failing packages at http://hydra.nixos.org/eval/1236698#tabs-still-fail, I'd really prefer we don't ship broken software.

All the packages in `melpaStablePackages` and `elpaPackages` should be fixed or marked broken. There may still be broken packages in `melpaPackages`; there are many more of those and I haven't gone through them all yet. Are you saying that I need to fix those before I merge this?
