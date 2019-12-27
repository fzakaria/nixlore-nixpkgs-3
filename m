From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirt: Failed to initialize a valid firewall backend
Date: Fri, 27 Dec 2019 03:39:30 +0000
Message-ID: <75878.c569178707@nixpkgs.nixlore.dev>
In-Reply-To: <75878@nixpkgs.nixlore.dev>
References: <75878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75878#issuecomment-569178707
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Impure workaround for the desperate: add the `ebtables` package to `environment.systemPackages`, and symlink `/sbin/ebtables` to `/run/current-system/sw/bin/ebtables-legacy`.

(I also tried `ebtables` from the `iptables-nftables-compat` package, which does not seem to work.)
