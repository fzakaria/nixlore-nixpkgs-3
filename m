From: "bake" <bake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Gitolite: Make directory readable for the group
Date: Sat, 27 Jul 2019 14:45:03 +0000
Message-ID: <63668.c515689398@nixpkgs.nixlore.dev>
In-Reply-To: <63668@nixpkgs.nixlore.dev>
References: <63668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63668#issuecomment-515689398
X-GitHub-Login: bake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you, I've just tested your modification and it works as expected. It also looks cleaner than just expanding the shellscript.

Out of curiosity: Do we need the `Z`in [`systemd.tmpfiles.rules`](https://github.com/aanderse/nixpkgs/blob/gitolite/nixos/modules/services/misc/gitolite.nix#L157)? I'm not familiar with tmpfiles, but it looks like it doesn't change anything, since the directories already got those permissions.
