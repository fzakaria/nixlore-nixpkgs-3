From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Implement NixOS container networking with networkd
Date: Wed, 23 Oct 2024 19:15:14 +0000
Message-ID: <69414.c2433236006@nixpkgs.nixlore.dev>
In-Reply-To: <69414@nixpkgs.nixlore.dev>
References: <69414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69414#issuecomment-2433236006
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cfouche3005 Unfortunately, if you set `boot.isContainer`, `networking.useHostResolvConf` is also being set to `true`. You need to set it to `false` if you aren't using `nixos-container` which bind-mounts `/etc/resolv.conf` from the host. This is not supported by `systemd-resolved` because resolved manages `/etc/resolv.conf`. Since you're using DHCP anyway, you don't need to use the nameservers configured on the host anyway.
