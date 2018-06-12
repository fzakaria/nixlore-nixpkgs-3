From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: provide multiple src url mirrors
Date: Tue, 12 Jun 2018 21:51:03 +0000
Message-ID: <41871.c396746303@nixpkgs.nixlore.dev>
In-Reply-To: <41871@nixpkgs.nixlore.dev>
References: <41871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41871#issuecomment-396746303
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a few hours where I wasn't able to access mariadb.org, but could access mariadb.com -- they both appear accessible now, though.

On the connector-c one, I happen to have some machines on a corporate network that doesn't allow FTP traffic from untrusted sites, because the connect-back port gets blocked.  The mirrors appear to be stable, but if we want to just have 1 of them it'd be nice to pick an HTTPS mirror instead of FTP/SSH.  Same issue as in https://github.com/NixOS/nixpkgs/pull/41761 and https://github.com/NixOS/nixpkgs/pull/41774

I was using an overlay for a bit that used the digitalocean mirror (https://downloads.mariadb.org/interstitial/connector-c-2.3.6/mariadb-connector-c-2.3.6-src.tar.gz/from/http%3A//mirror.nodesdirect.com/mariadb/?serve), but I noticed it was down several times, which is why I added 3 of them.  It's a little awkward because of the long, version-specific prefix, so it doesn't fit well into `mirrors.nix` unfortunately.  

FWIW while these are third-party mirrors, they're listed on the official download site:
https://downloads.mariadb.org/connector-c/2.3.6/
