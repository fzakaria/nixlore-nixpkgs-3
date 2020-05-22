From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Modify buildGoModules to use -mod=vendor instead of the go package cache.
Date: Fri, 22 May 2020 15:41:03 +0000
Message-ID: <86376.c632759937@nixpkgs.nixlore.dev>
In-Reply-To: <86376@nixpkgs.nixlore.dev>
References: <86376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86376#issuecomment-632759937
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After seeing this in the wild for a while I'm not sure if that's the way to move forward: while the old approaches certainly had their issues, we now seem to push the task of solving messed-up dependency situations in downstream sources to our package-maintainers.

Previously I was able to work around this by generating some sort of `deps.nix` or by using `buildGoModule` to let `gomod` do the job of fetching the proper sources. Now it seems to me that I have to search e.g. for proper git revisions of dependencies to override those if needed which is IMHO another source of possible packaging bugs.

Also, regenerating huge patches of a `vendor/` directory is at least from my PoV not really a benefit over having to maintain automagically generated Nix-expressions with dependencies.

I may have missed something, but can someone explain why this is even needed? And, am I wrong with this assumption? Or in other words, shouldn't we keep the original behavior for "problematic" packages?
