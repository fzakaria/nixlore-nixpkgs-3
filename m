From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-networkd: Generated network configuration breaks resolved DBus API
Date: Wed, 19 Jul 2017 22:35:15 +0000
Message-ID: <18962.c316538979@nixpkgs.nixlore.dev>
In-Reply-To: <18962@nixpkgs.nixlore.dev>
References: <18962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18962#issuecomment-316538979
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue of 99-main.network matching everything leads to cjdns being broken when networkd is enabled. ☹️

I see additional options to fix this which have not been mentioned yet:

* Support networkd's `Unmanaged` option to explicitly take interfaces away from the all-matching `99-main` network.
* Reduce the unconditional matching of 99-main to `Name = en*` like in the `man systemd.network` example “DHCP on ethernet links“, or `Name = en* wl*`.

I'll work on a PR for the `Unmanaged` option as this should be non-controversial, and, as a baseline, would allow all setups with additional configuration on what should be unmanaged.
