From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-online-accounts: use wrapGAppsHook instead of own fixup
Date: Sun, 12 Jun 2016 18:43:56 +0000
Message-ID: <16183.c225453267@nixpkgs.nixlore.dev>
In-Reply-To: <16183@nixpkgs.nixlore.dev>
References: <16183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16183#issuecomment-225453267
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for working on that issue.

The preferred route for patches is to go into master first and then be cherry-picked onto stable as appropriate (you can note this in the PR description or create a separate PR).

Best create a separate pull request against master, that will include gnome3_20 and edit the description of this PR to make clear it's intended for stable.

Regarding testing: The best course is to work based on the nixos-unstable channel branch, because that's ususally close enough to master to merge cleanly, while you still get the benefit of the binary caches.
Try `nixos-rebuild -I nixpkgs=/your/nixpkgs:nixos=/your/nixpkgs/nixos:nixos-config=/testing/configuration.nix build-vm`
The `-I` flag can also be given by setting `$NIX_PATH` in your shell env, or by `nix.nixPath` in your config.
