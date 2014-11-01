From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] badvpn: Add debug flag to enable assertions.
Date: Sat, 01 Nov 2014 14:29:00 +0000
Message-ID: <4762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4762
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds a "debug" flag to prevent NDEBUG from being passed, enabling assertions.

This works by setting the CMAKE_C_FLAGS to whatever we need them to be, while setting the CMAKE_BUILD_TYPE back to empty (set to Release by the default builder). Because otherwise -DNDEBUG would be added by cmake on top of our flags, nullifying the effect.

It would be nice to do this in a way that all cmake packages would have this functionality automatically, but right now I really need this.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4762
base-commit: faaa8a6acf1523c09cbc40c93efde6c9ce745711
