From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] networkmanager: add opensresolv
Date: Tue, 25 Feb 2014 00:34:35 +0000
Message-ID: <1828.c35961295@nixpkgs.nixlore.dev>
In-Reply-To: <1828@nixpkgs.nixlore.dev>
References: <1828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1828#issuecomment-35961295
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't work for me. My `/etc/resolv.conf` is still managed by NetworkManager. openresolv never gets involved and nscd isn't restarted. Of course, NetworkManager has zilch for documentation, but from the source code (http://cgit.freedesktop.org/NetworkManager/NetworkManager/tree/src/dns-manager/nm-dns-manager.c) it looks like you also need to set `dns=dnsmasq` in `/etc/NetworkManager/NetworkManager.conf`.
