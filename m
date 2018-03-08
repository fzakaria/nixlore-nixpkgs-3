From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bumping ATS2 version form 0.3.7 to 0.3.9
Date: Thu, 08 Mar 2018 23:28:14 +0000
Message-ID: <36552.c371660676@nixpkgs.nixlore.dev>
In-Reply-To: <36552@nixpkgs.nixlore.dev>
References: <36552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36552#issuecomment-371660676
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bbarker well, notice there are _separate_ checkboxes for sandbox and for platforms, i.e. it is normal to say «built on Ubuntu without sandbox» (this means ticking «other Linux» without ticking «sandbox»). Then it depends on the package — for ATS2 I will just assume that they don't add new impurities in minor releases.

Often  change can be properly built by asking the Borg bot, but I will not even try for ATS2.

By the way, the standard commit message for such a change is «ats2: 0.3.7 -> 0.3.9» (with extra information, if any, added afterwards, possibly on a new line).

As for recipe for sandboxing — this is different for NixOS (generated config), so the full description could be slightly too large for the template. Do you have `$NIX_CONF_DIR` environment variable? The default location should be `/etc/nix/nix.conf`, and it might need to be created.
