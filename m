From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] buildEnv: Check the content of colliding paths.
Date: Sun, 23 Nov 2014 19:52:56 +0000
Message-ID: <5096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5096
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Originally wanted to include `ignoreCollisions` in cups-progs, but I think it's better if we use `ignoreCollisions` only if there are _real_ collisions between files with different contents.

Of course, we also check whether the file permissions match, so you get a collision if contents are the same but the permissions are different.

Cc for review to @edolstra and @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5096
base-commit: 48fad440f105df36160a433868e6a0b1928d1c50
