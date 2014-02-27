From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] networkmanager: add opensresolv
Date: Thu, 27 Feb 2014 12:20:34 +0000
Message-ID: <1828.c36236245@nixpkgs.nixlore.dev>
In-Reply-To: <1828@nixpkgs.nixlore.dev>
References: <1828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1828#issuecomment-36236245
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iElectric I'll take a look at Debian's `resolvconf`. As for the contents of `/etc/resolv.conf`, the problem was never having incorrect DNS settings there. The problem is that when those settings change, the nscd cache needs to be invalidated, which isn't happening. If NetworkManager would go through openresolv like the other components of NixOS, then the nscd cache would automatically be invalidated. Your `/etc/resolv.conf` isn't generated through openresolv, or the first line would be `# resolv.conf from NetworkManager`.

@edolstra The major desktop distros use NetworkManager for networking and dnsmasq for DNS caching (rather than nscd). NetworkManager has the capability to manage a dnsmasq server.
