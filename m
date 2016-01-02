From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] calibre: make unrar support optional, and bump to latest version
Date: Sat, 02 Jan 2016 18:05:11 +0000
Message-ID: <12098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12098
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed  in #12091, even though the calibre derivation says it is GPLv3, the calibre package contains and builds its own copy of the non-free unrar library.

This PR makes the unrar feature optional.
- If unrarSupport is false (the default), then unrar support is removed [with the same patch that Debian applies](http://sources.debian.net/patches/patch/calibre/2.45.0%2Bdfsg-1/dont_build_unrar_plugin.patch/).  In this case calibre's license is set to gpl3.
- If unrarSupport is true, then calibre is built normally, but the license attribute is set to unfreeRedistributable.

cc @nckx and maintainers @viric @domenkozar @pSub @AndersonTorres

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12098
base-commit: 8a985d97a1ba3db53d51041dfc0b84542679c56e
