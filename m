From: "doublec" <doublec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Update picolisp to 3.1.6
Date: Wed, 18 Jun 2014 21:55:41 +0000
Message-ID: <3006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3006
X-GitHub-Login: doublec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This changes the existing recipe for picolisp to upgrade to 3.1.6. It adds the ability to install either the 32 bit or 64 bit version and selects a default based on the system. Instead of bootstrapping the 64 bit version via java, and requiring a largish java install just for bootstrap, it builds the 32 bit version and bootstraps using that.

The install paths follow the debian install of picolisp and correctly installs the helper scripts with the right paths and wrappers. I've tested that the shared library extensions are found and loaded correctly in these locations.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3006
base-commit: 3ae3f3272fa2565aeb661631aa36507093c6c9ed
