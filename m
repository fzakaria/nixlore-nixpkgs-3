From: "ierton" <ierton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Support SOCKS5 proxy for the Syncthing service
Date: Thu, 03 Mar 2016 18:39:56 +0000
Message-ID: <11738.c191906320@nixpkgs.nixlore.dev>
In-Reply-To: <11738@nixpkgs.nixlore.dev>
References: <11738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11738#issuecomment-191906320
X-GitHub-Login: ierton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. Regarding all_proxy, I already wrote about the fact that syncthing uses different *_proxy variables for different purposes. What I didn't mention is the fact that for typical setups those variable should have _different_ values. In my situation (which I would call typical) syncthing requires two _different_ proxy servers to operate beyond the firewall: http-proxy for HTTP protocol used and socks-proxy for binaries.

Because of this complexityI think that proxy support in syncthing is clumsy and too young to be called stable. Inexperienced users probably shouldn't use this feature, and experienced ones usually prefer to know what exactly they are doing.
