From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix magic-wormhole
Date: Mon, 04 Sep 2017 06:26:09 +0000
Message-ID: <28947.c326876186@nixpkgs.nixlore.dev>
In-Reply-To: <28947@nixpkgs.nixlore.dev>
References: <28947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28947#issuecomment-326876186
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested the changes in this branch with `nix-shell -p nox --run "nox-review wip --against HEAD~4"`, but it seems there are some build errors not related to this change, those packages were broken anyway. Not sure if there are some build errors actually caused by these changes.

How can there be so many broken packages? Shouldn't nox-review provide quite good protection against it? I guess packages can break if there happens some conflicting changes in separate branches and then they are both merged. But these failures seem like the package definition is broken itself.

@FRidh Btw, you had upgraded magic-wormhole package from 0.9.2 to 0.10.2. Did you actually manage to build it? It broke for me at least, but this should fix it.
