From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/programs.npm: Fix rebuild of nixos system
Date: Sun, 19 Apr 2020 20:43:29 +0000
Message-ID: <85581.c616222202@nixpkgs.nixlore.dev>
In-Reply-To: <85581@nixpkgs.nixlore.dev>
References: <85581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85581#issuecomment-616222202
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand now what you tried to explain in #84599 . I think the proper fix for this would be to add the `npm` attribute to all `nodePackages`* sets. There's an infinite number of overlays users can apply that might break modules. We can't ever make all of NixOS' modules compatible with every one of them. On the other hand, we should make all sets such as `nodePackages` and `nodePackages_10_x` have the same attributes.

I'm afraid @calbrecht this is my last advice, I can't help you further as I need a break from contributing here. I have other more important tasks for the few up coming months so I shouldn't be seen here. Please don't `@quote` me or invite me to review PRs.
