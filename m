From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix ghcjs socket.io usage
Date: Tue, 31 Oct 2017 22:14:16 +0000
Message-ID: <31062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31062
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Old style node packages should go away
2. Previous fix was the worst possible way to solve the issue, and only applied to interactive shell environments (like what cabal2nix would generate).

I also originally thought NODE_PATH was deprecated, but if it works in node 6 that may not be the case.

If there's a need for, and a way to, generate NODE_PATH in such a way that it doesn't conflict with an existing NODE_PATH, that would be an appreciated fix as well.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31062
base-commit: 947d48cdaf1dbe2440fba7396ce1007ec4226229
