From: "rizsotto" <rizsotto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] w3m package fix (second attempt)
Date: Tue, 31 Jul 2012 21:51:43 +0000
Message-ID: <77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77
X-GitHub-Login: rizsotto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The configure script picks up libbsd.so from the host machine.
It uses simple find command to locate the file, but the linker
can not use it.

The fix replace the search path to /no-such-path

---
GitHub: https://github.com/NixOS/nixpkgs/pull/77
base-commit: 53007311775716454abb2b054df3994be980e892
