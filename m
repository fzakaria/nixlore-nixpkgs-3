From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] connman: add option to disable connman-vpn
Date: Tue, 06 Sep 2016 02:37:47 +0000
Message-ID: <18323.c244836707@nixpkgs.nixlore.dev>
In-Reply-To: <18323@nixpkgs.nixlore.dev>
References: <18323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18323#issuecomment-244836707
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know how it's supposed to work so I added an option to enable it manually: is there a way to trigger the start in case a VPN is configured?

I don't think there is, `connman-vpn` automatically read files changed or added in `/var/lib/connman-vpn/` or `$VPN_STORAGEDIR` and sets vpn connections accordingly.

Disabling vpn by default can be debatable as it is part of `connmanctl` functionality, and might break users setups.
Setting `enableVPN` default to `true` should be safer.

Side note, connman vpn is very "un-nixish", configuration is not managed by the module and vpn clients packages have to be installed manually.
This should be implemented at some point but it is clearly out of scope of this PR.
