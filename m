From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: set r-x group permissions on /var/log/journal
Date: Tue, 07 Feb 2017 21:34:40 +0000
Message-ID: <22503.c278147583@nixpkgs.nixlore.dev>
In-Reply-To: <22503@nixpkgs.nixlore.dev>
References: <22503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22503#issuecomment-278147583
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened the issue https://github.com/systemd/systemd/issues/5264 to see what systemd guys think about my problem... FYI, there is also a more detailled description of this issue. 

Otherwise, Archlinux `chmod 2755` the file `/var/log/journal` (see https://git.archlinux.org/svntogit/packages.git/tree/systemd/trunk/PKGBUILD#n192).
So, maybe we could do a `chmod 750` to fix this issue? ;)

@abbradar did you tryied a fresh installation of systemd >= 231? Because I didn't have this problem with systemd 217.
