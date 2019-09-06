From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: allow iwd as Wi-Fi backend
Date: Fri, 06 Sep 2019 16:13:53 +0000
Message-ID: <68147.c528917726@nixpkgs.nixlore.dev>
In-Reply-To: <68147@nixpkgs.nixlore.dev>
References: <68147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68147#issuecomment-528917726
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I thought the assert that's in this change was specifically because NM controls the IWD lifecycle when IWD is used with NM. I may have had the `/var/lib/iwd` directory because I had briefly directly enabled `iwd`, but my setup is working fine without the extra `wantedBy` you have suggested, again (I thought), due to NM controlling the IWD lifecycle in this scenario.

Do you want me to pull the commit from #68213 in here, or just review it and make this PR depend on merging it first?
