From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Node2nix: switch to community-maintained fork
Date: Tue, 10 Mar 2020 22:01:54 +0000
Message-ID: <82228.c597339139@nixpkgs.nixlore.dev>
In-Reply-To: <82228@nixpkgs.nixlore.dev>
References: <82228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82228#issuecomment-597339139
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also realize that there is discrepancy between what people typically want for projects and what people want for packages in Nixpkgs.

For the former, we probably want more accuracy (at least I do, because I have people whose production deployments will break if I don't simulate NPM correctly), but for the latter we probably want to be more pragmatic -- in Nixpkgs, we typically deploy end-user software and we want that to work. To accomplish that, temporary hacks/fixes and overrides/hack, and slight mismatches between dependencies deployed by node2nix and NPM are more acceptable.

To address the latter requirement, maybe having a more hackable implementation for Nixpkgs could (with a common infrastructure shared by both implementations) could help. Maybe that's also something we want to discuss to make these kind of changes less painful in the future.
