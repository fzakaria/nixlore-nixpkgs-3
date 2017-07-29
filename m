From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome: Fix the issue `Using the 'memory' GSettings backend issue`
Date: Sat, 29 Jul 2017 16:54:33 +0000
Message-ID: <26113.c318843632@nixpkgs.nixlore.dev>
In-Reply-To: <26113@nixpkgs.nixlore.dev>
References: <26113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26113#issuecomment-318843632
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `${gnome3.dconf}/lib/gio/modules` points `GIO_EXTRA_MODULES` to an inexistent directory `/nix/store/fnwqja5vshafjdlmwc1c54h4pqklrsq0-dconf-0.26.0/lib/gio/modules`. On the other hand `wrapGAppsHook` links to `/nix/store/7snbgaz22204wpril41sr9prnqqg5636-dconf-0.26.0-lib/lib/gio/modules` (the `lib` output). It looks like #24133 is to blame.

The solution would be to use `gnome3.dconf.lib` instead of `gnome3.dconf` or use `wrapGAppsHook`, which [already depends](https://github.com/NixOS/nixpkgs/blob/4d66de88fffada1f4970e5173be78c1ef30a8798/pkgs/top-level/all-packages.nix#L344-L346) on the `lib` output.
