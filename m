From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling NetworkD doesn't appear to symlink the resolv.conf
Date: Fri, 12 May 2017 05:14:21 +0000
Message-ID: <25706.c300985699@nixpkgs.nixlore.dev>
In-Reply-To: <25706@nixpkgs.nixlore.dev>
References: <25706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25706#issuecomment-300985699
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There should probably be a script that is executed here: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/tasks/network-interfaces-systemd.nix that sets up the symlink.

It could also be here: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/networking.nix#L225-L231 as this place is where it decides to setup a link from dnsmasq-resolv.conf or from resolv.conf. Even when dnmasq is enabled, I believe there should still be a /etc/resolv.conf.
