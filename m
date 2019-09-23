From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] networkd: don't managed interfaces set up by script
Date: Mon, 23 Sep 2019 08:52:33 +0000
Message-ID: <48811.c534012433@nixpkgs.nixlore.dev>
In-Reply-To: <48811@nixpkgs.nixlore.dev>
References: <48811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48811#issuecomment-534012433
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we all agree the current wildcard match on everything definitely is too obtrusive.

However, after some thinking, I prefer @fpletz's idea - We can't know all network interfaces we explicitly want to ignore upfront - This is even more the case where people dynamically add interfaces, bridges etc.

Only enabling DHCP on interfaces explicitly specified however might be too unflexible, in the case of live installation media for example.

What about `[Match]` containing `Name=en* wlp* eth* wlan*` as suggested, or an appropriate `Type=` section, in case we want to keep supporting a generic `networking.useNetworkd` option?
