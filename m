From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] hardening: fix #18995
Date: Wed, 09 Aug 2017 01:45:03 +0000
Message-ID: <28029.c321128877@nixpkgs.nixlore.dev>
In-Reply-To: <28029@nixpkgs.nixlore.dev>
References: <28029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28029#issuecomment-321128877
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> now that hardening is not enabled outside nix-build environment?

Does this change actually do that? I thought everyone was pretty much in agreement that `nix-shell` should always provide exactly the build environment, lest testing become a nightmare.

> As you point out, though, that does mean that the hardening would silently not apply if e.g. a Makefile sets -O. So, I'm thinking I should back out of that change, and within package definitions, people should just learn to unset the appropriate hardening flags if the target software requires, say, -O instead of -O2 to work (and, of course, we should document that as a potential gotcha in the user guide).

Almost every single person who wants to do C/C++ development with Nix will (continue to) be badly bitten if you leave things the way they currently are in master and have been historically, user guide or no. Completely and silently breaking debug info unless you set an esoteric configuration flag that nobody outside of Nix has any context for is an incredibly bad user experience. If packages are broken, fix the packages. I'm not even convinced there's a significant proportion of packages that have -O0 or -O1 hardcoded in their release builds in the first place without a good reason (or at all, for that matter), and when there is a good reason, silently clobbering it represents a frustrating landmine for packagers.

To be very clear, this goes for both `nix-shell` environments and `nix-build` itself. I often need to build dependencies with debug info, and Nix should not sabotage that.
