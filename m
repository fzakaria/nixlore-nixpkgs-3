From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install: mkdir /run/user/0
Date: Sun, 08 May 2016 12:06:43 +0000
Message-ID: <14759.c217712058@nixpkgs.nixlore.dev>
In-Reply-To: <14759@nixpkgs.nixlore.dev>
References: <14759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14759#issuecomment-217712058
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some related stuff I found:
- nixos install log failing on build : http://pastebin.com/EgT6ZcLu
- #nixos logs with someone having the same issue: https://botbot.me/freenode/nixos/2016-04-16/?page=1
- nix-dev user with the same issue: https://www.mail-archive.com/nix-dev@lists.science.uu.nl/msg18768.html

It looks like it's always happening when nix-env is trying to build something, which would explain why it's more likely to happen on the minimal ISO. It's like systemd is not entirely setup when the builder starts depending on the tmp folder.
