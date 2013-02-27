From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stdenv/setup.sh: Always run postPatch hook.
Date: Wed, 27 Feb 2013 11:55:54 +0000
Message-ID: <340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure whether this was by intention (was it, @edolstra? then we might need to fix the documentation), but so far `postPatch` hooks were silently skipped whenever the `patches` list was empty. This change could possibly change the build results of the following packages:
- gcc
- cmake (264)
- systemtap
- quemu-kvm

These packages all have in common that they have a `postPatch` hook and the `patches` list can be empty when certain conditions are met.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/340
base-commit: ad76386ff7d4664155ba2f72c57395060f6c0e7c
