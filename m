From: "bdimcheff" <bdimcheff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Fix compiled-in /bin/bash in foomatic filters
Date: Mon, 22 Dec 2014 01:51:49 +0000
Message-ID: <5428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5428
X-GitHub-Login: bdimcheff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Foomatic filters contained a 64-char c string hardcoded to /bin/bash.  This caused some filters (at least pdftops) to fail.

I also had to increase the size of the string because nix paths are too long to fit in 64 chars.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5428
base-commit: 6a7971bee73a560b6cb5ced97bbe364b01e3cd6d
