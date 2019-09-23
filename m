From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] networkd: don't managed interfaces set up by script
Date: Mon, 23 Sep 2019 07:04:29 +0000
Message-ID: <48811.c533981715@nixpkgs.nixlore.dev>
In-Reply-To: <48811@nixpkgs.nixlore.dev>
References: <48811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48811#issuecomment-533981715
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When setting `networking.useNetworkd = true`, and `useDHCP = true`, it almost works on a new machine. But if one sets some VPNs (like wireguard/zerotierone/...) that manage interface addresses, networkd should be turn off for these interfaces but the `matchConfig.Name=*` of the `99-main` unit does not turn it off.
This PR ensures that networkd will not interfere on these interfaces.

Maybe when `networking.useNetworkd = true`, and `useDHCP = true`, only default wired and wireless interfaces (named like `en*` and `wlp*`) should be matched in the default unit `99-main`.
Anyway `useDHCP` will continue to set `DHCP=true` inside each other network unit for each configured interfaces.
