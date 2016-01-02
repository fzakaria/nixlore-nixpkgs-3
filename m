From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unrar license change added a non-free dependency to calibre
Date: Sat, 02 Jan 2016 15:14:33 +0000
Message-ID: <12091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12091
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since #12084 made unrar nonfree, calibre is now non-free as well as it depends on unrar.

Looking through the source code of calibre, it includes (and builds) its own copy of unrar anyhow, so it is not clear to me why we add unrar to the LD_LIBRARY_PATH (calibre works just fine without the LD_LIBRARY_PATH wrapper).

Should we do something about this?  AFAICT there are two options:
1. Patch out unrar support from calibre, [just like Debian does](http://sources.debian.net/patches/patch/calibre/2.45.0%2Bdfsg-1/dont_build_unrar_plugin.patch/).  This would keep calibre free.
2. Set calibre's license to unfreeRedistributable, just like unrar.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12091
