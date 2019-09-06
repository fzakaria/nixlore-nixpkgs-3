From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: allow iwd as Wi-Fi backend
Date: Fri, 06 Sep 2019 16:19:22 +0000
Message-ID: <68147.c528919519@nixpkgs.nixlore.dev>
In-Reply-To: <68147@nixpkgs.nixlore.dev>
References: <68147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68147#issuecomment-528919519
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm, I thought the assert that's in this change was specifically because NM controls the IWD lifecycle when IWD is used with NM. I may have had the /var/lib/iwd directory because I had briefly directly enabled iwd, but my setup is working fine without the extra wantedBy you have suggested, again (I thought), due to NM controlling the IWD lifecycle in this scenario.

Yeah, I think because of that the state directories would already have been ready.
The wantedBy is already in the iwd module so that's why it's there.

> Do you want me to pull the commit from #68213 in here, or just review it and make this PR depend on merging it first?

I'm not sure if we're going the route of enabling the `iwd` module conditionally within the networkmanager module (I think it could be possible) or duplicating it.
Looking at the code here, using `cfg.packages` actually adds the packages to the same options as the iwd module does already. So I think it would be fine to just enable iwd within the networkmanager module.
