From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] make nixos.stateVersion mandatory
Date: Fri, 02 Aug 2019 13:48:39 +0000
Message-ID: <65314.c517707530@nixpkgs.nixlore.dev>
In-Reply-To: <65314@nixpkgs.nixlore.dev>
References: <65314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65314#issuecomment-517707530
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, it's kind of bad UX if we now make `stateVersion` mandatory, but at some later point deprecate that option in favor of per-module stateVersion's as described in https://github.com/NixOS/nixpkgs/pull/50112#issuecomment-438769388 (but with `stateVersion`'s declared in `configuration.nix`, not in /var/lib/nixos)

So it's arguably better if we *first* figure out the per-module `stateVersion`, and only after that make it mandatory. This also means a lot of users won't ever see a warning for it being unset, because they're not using any modules that need it.

But then again, figuring out per-module `stateVersion` will take some time, likely with an RFC, and until that point users who don't have the global `stateVersion` set are at risk of breakage
