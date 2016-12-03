From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] common update script (do not merge, PR opened for comments)
Date: Sat, 03 Dec 2016 16:51:08 +0000
Message-ID: <20844.c264650650@nixpkgs.nixlore.dev>
In-Reply-To: <20844@nixpkgs.nixlore.dev>
References: <20844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20844#issuecomment-264650650
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel @FRidh i tried to switch to ``meta.scriptUpdate`` but that will require a rebuild. if we stick to ``passthru.scriptUpdate`` then build of package is not required in order to run the ``nix-shell update.nix ...``. I do think ``updateScript`` fits more into ``meta`` then ``passthru`` but we would have to change something else to get this working in as ``meat`` attribute. I think this is out of scope for this PR, but if somebody feels very strongly that this should be in ``meta`` then that person should create a PR. I currently care getting this into nixpkgs without much change to existing infrastructure.

@Profpatsch update attribute is not going to be used but ``passthru.updateScript``.

@7c6f434c @FRidh this PR doesn't restrict none of your ideas about having update script with fetchFrom* functions. it is good to have this discussion, i'm just making it clear that nothing blocks this PR.

the code has been rebased on current master and suggestions from @Mic92 were added.

if no further concerns are raised i will merge this on Monday evening hawaii timezone. after that i plan to move my currently used update scripts to nixpkgs (in a separate PR).
