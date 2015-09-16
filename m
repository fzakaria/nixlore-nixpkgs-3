From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 15.09 UEFI install fails to boot with Nvidia (nouveau)
Date: Wed, 16 Sep 2015 21:58:48 +0000
Message-ID: <9893.c140907191@nixpkgs.nixlore.dev>
In-Reply-To: <9893@nixpkgs.nixlore.dev>
References: <9893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9893#issuecomment-140907191
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The installer itself boots fine, right?

Nouveau might be chosen as the default by X, but it doesn't work everywhere IIRC. On Maxwell cards, "modesetting" driver [seems preferred](http://www.phoronix.com/scan.php?page=news_item&px=nouveau-drop-glamor-max). `/var/log/X.0.log.old` should show more details (unless you restarted X multiple times since then).
