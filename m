From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gnomeExtensions.drop-down-terminal: init at v24
Date: Sat, 28 Sep 2019 12:48:56 +0000
Message-ID: <69834.c536186911@nixpkgs.nixlore.dev>
In-Reply-To: <69834@nixpkgs.nixlore.dev>
References: <69834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69834#issuecomment-536186911
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This one require a few dependencies at runtime which needs fixing:

- Needs typelib from `vte`, so needs something similar to eg. this but for `vte` https://github.com/NixOS/nixpkgs/blob/373f59f4093108c814637bb39130bb245484c210/pkgs/desktops/gnome-3/core/gnome-shell-extensions/default.nix#L20-L25
- It runs stuff with `gjs` so that needs an absolute path, so similar to eg. this: https://github.com/NixOS/nixpkgs/blob/373f59f4093108c814637bb39130bb245484c210/pkgs/applications/backup/deja-dup/fix-paths.patch#L7-L8
