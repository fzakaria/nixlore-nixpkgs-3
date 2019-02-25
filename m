From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] assorted gnome updates
Date: Mon, 25 Feb 2019 13:40:00 +0000
Message-ID: <56174.c467014499@nixpkgs.nixlore.dev>
In-Reply-To: <56174@nixpkgs.nixlore.dev>
References: <56174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56174#issuecomment-467014499
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the thumbnailing script refuse to run due `/var/cache/fontconfig` not being present. A simple, but ad-hoc fix is telling gnome-desktop to use `PKG_CONFIG_FONTCONFIG_CACHEDIR = "/etc/fonts";`.

I guess a more robust fix is only mounting the fontconfig cache if it actually exists.
