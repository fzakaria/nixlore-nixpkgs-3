From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add config.services.xserver.windowManager.sway
Date: Tue, 19 Mar 2019 17:44:36 +0000
Message-ID: <19663.c474490761@nixpkgs.nixlore.dev>
In-Reply-To: <19663@nixpkgs.nixlore.dev>
References: <19663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19663#issuecomment-474490761
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird, if I add `programs.sway.enable = true;` to my `configuration.nix` and also put `"sway"` in my `extraGroups`, then running `sway` gives me `Couldn't exec sway-setcap: Permission denied`.

Getting a permission error is weird, given that I'm part of the group.

If I run `sway` as root, I get `03/19/19 13:42:51 - [main.c:48] [wlc] Failed to add socket to wayland display`.
