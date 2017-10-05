From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing NixOS to replace Ubuntu
Date: Thu, 05 Oct 2017 11:00:53 +0000
Message-ID: <30119.c334432068@nixpkgs.nixlore.dev>
In-Reply-To: <30119@nixpkgs.nixlore.dev>
References: <30119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30119#issuecomment-334432068
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't delete anything in `/home/` (you can ask it to create a user together with a home directory, though), and it doesn't touch directories it doesn't understand (like `/do-not-touch/`), but I guess it touches a lot of top-level directories — at the very least `/nix/`, `/etc/`, `/bin/` (to create a symlink `/bin/sh`), `/usr/` (to create a symlink `/usr/bin/env`), `/var/` (maybe only after boot, but I guess this distinction doesn't matter), `/boot/`, `/dev/` and `/run/` (but these two are supposed to be on tmpfs anyway). And `/home/` if you describe any users in configuration (which is optional).
