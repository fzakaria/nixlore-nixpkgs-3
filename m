From: "Maxdamantus" <Maxdamantus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xorg-server: Fix XKB_BINDIR usage.
Date: Sun, 26 Jul 2015 00:52:02 +0000
Message-ID: <8993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8993
X-GitHub-Login: Maxdamantus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, XKB_BINDIR was read inside a loop over the program
arguments, so was only read if it had arguments that weren't matched by
the first some number of checks.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8993
base-commit: 6a3b25dbd3e1f3a7257bc34e97d51254392484c2
