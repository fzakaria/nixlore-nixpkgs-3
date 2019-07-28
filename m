From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/xdg: disable portals (again, again)
Date: Sun, 28 Jul 2019 21:26:55 +0000
Message-ID: <65449.c515796472@nixpkgs.nixlore.dev>
In-Reply-To: <65449@nixpkgs.nixlore.dev>
References: <65449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65449#issuecomment-515796472
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`xdg-desktop-portal` was only factored outside of `flatpak` because of the usecase in https://github.com/NixOS/nixpkgs/pull/65449/commits/4cb9a1fa7d275b230ccb6859aecf5794a06d93c8.

Since it's directly related to flatpak it's pulling in all those dependencies, it doesn't belong default.
The name `xdg` doesn't really have relation to the other xdg modules which are just for freedesktop specs.
And I think the closure was 604MiB.

> Could we have GTK_USE_PORTAL just be conditional on xdg.extraPortals being non-empty? That way we avoid another option.

See description https://github.com/NixOS/nixpkgs/pull/65449/commits/4cb9a1fa7d275b230ccb6859aecf5794a06d93c8. Really shouldn't be set default like that.
