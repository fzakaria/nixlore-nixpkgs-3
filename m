From: "ThibautMarty" <ThibautMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kicad: fix #49089 by adding libraries files
Date: Thu, 14 Mar 2019 18:02:57 +0000
Message-ID: <57452.c472992269@nixpkgs.nixlore.dev>
In-Reply-To: <57452@nixpkgs.nixlore.dev>
References: <57452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57452#issuecomment-472992269
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed.

I'm not sure if `preferLocalBuild` is made for this purpose though. Not according to the doc.
I think there is an other mechanism to prevent Hydra building a package.

But the easiest solution may be to remove `kicad-with-3d` from `all-packages.nix` and let user build it with an overlay or an override with the `enable3d` option ? (That's not obvious for users though)
By the way `enable3d` may not be the best name for that option (KiCad does use 3D acceleration).
