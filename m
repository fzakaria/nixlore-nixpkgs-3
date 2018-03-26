From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: pptp in NetworkManager requires kernel module nf_conntrack_pptp, which is not present by default
Date: Mon, 26 Mar 2018 18:45:24 +0000
Message-ID: <30756.c376270920@nixpkgs.nixlore.dev>
In-Reply-To: <30756@nixpkgs.nixlore.dev>
References: <30756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30756#issuecomment-376270920
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `networking.firewall.connectionTrackingModules` to contain `"pptp"` will result in the `nf_conntrack_pptp` module being loaded, similar to fixing the networkmanager's code modprobe`-ing said kernel module at runtime, as done in above patch ;-)

You can get some details on the security of PPTP [here](https://www.ovpn.com/en/blog/pptp-has-become-obsolete/) (article from 2014), the [schneier article](https://www.schneier.com/academic/pptp/faq.html), and even a decryption tool at [crack.sh](https://crack.sh/pptp/). So it might be a good idea to not use PPTP anymore.

Simply having this networkmanager plugin inside nixpkgs of course doesn't pose a direct security threat to everyone, but higher chance of coderot, as there's neither automated testing nor somebody available to maintain this package, I thought it would be the best to just remove it.

Maybe there are ways to operate PPTP in a secure fashion, @obadz, can you shed some light on that as a pppd maintainer?
