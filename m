From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdm: refactor to properly handle wayland sessions
Date: Wed, 08 Jan 2020 02:52:28 +0000
Message-ID: <76985.c571868572@nixpkgs.nixlore.dev>
In-Reply-To: <76985@nixpkgs.nixlore.dev>
References: <76985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76985#issuecomment-571868572
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, core-shell doesn't add `gnome-shell` in `systemd.packages` https://github.com/NixOS/nixpkgs/blob/9e323fbc2a5e554bce2112ed8cc0c39593f51eed/nixos/modules/services/x11/desktop-managers/gnome3.nix#L239. It's being added because of being in `xdg.portals` is totally an accident and we should fix that.
