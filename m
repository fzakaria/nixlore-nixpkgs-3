From: "jess-sch" <jess-sch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nftables fails to restart after libvirtd gets started
Date: Sat, 17 Apr 2021 22:49:38 +0000
Message-ID: <88643.c821898116@nixpkgs.nixlore.dev>
In-Reply-To: <88643@nixpkgs.nixlore.dev>
References: <88643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88643#issuecomment-821898116
X-GitHub-Login: jess-sch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since iptables and nftables [work completely fine together](https://wiki.nftables.org/wiki-nftables/index.php/Troubleshooting), I'm seriously questioning the value of having the `ip_tables` check in `nixpkgs/nixos/modules/services/networking/nftables.nix` at all.

Simply removing the `checkScript` portion of the service would obviously solve this problem, as well as any future "bad piece of software decided to load `ip_tables` and now I can't update my firewall" issues.
