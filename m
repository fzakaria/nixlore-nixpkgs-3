From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: Allow setting the boot root explicitly
Date: Wed, 30 Apr 2014 20:33:15 +0000
Message-ID: <2456.c41846641@nixpkgs.nixlore.dev>
In-Reply-To: <2456@nixpkgs.nixlore.dev>
References: <2456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2456#issuecomment-41846641
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting root to "" is the reasonable thing to do in a world without subvolumes, since if `/` and `/boot` are not the same device `/boot` must be a mount point.

Well I suppose bind-mounted `/boot` would have the same problem.
