From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pure Python Proposal: add --no-deps to builder and set allow-hosts=None
Date: Tue, 20 Nov 2012 23:59:03 +0000
Message-ID: <185.c10580024@nixpkgs.nixlore.dev>
In-Reply-To: <185@nixpkgs.nixlore.dev>
References: <185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185#issuecomment-10580024
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would also like to get the python rework merged in. It enables testing for many packages and some branches also allow modules to satisfy their own dependencies (by using .pth files) without using wrapper env vars, amongst other useful features.

@garbas regarding the circular dependencies: If I understand correctly, you reported that in nixpkgs we currently cannot install some python modules because of circular dependencies (which easy_install tries to resolve). From what I can see, this is also the case in the python rework fork. I think this change here will help because it prevents easy_install from trying to resolve any dependencies at all. Each module will happily install its own code and where we have e.g. two modules which depend on each other, we can just include both of them as build inputs to a nix expression, so they will both be available, thereby bypassing the problem. Did I get that wrong?

My concern with this patch is that hydra will evaluate expressions without allowing easy_install to grab the dependencies, so we probably won't see any build failures, but many things may no longer work which currently do work. Since we have most tests disabled hydra probably won't be able to tell us.

On the other hand, this patch is pretty simple and I don't know how long it will take us to finish off the rework, or to have it accepted. I wouldn't be opposed to trying this out to see if there really is a problem (perhaps I'm just imagining it).
