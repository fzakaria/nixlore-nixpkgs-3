From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] v8: fix build(s)
Date: Mon, 28 Mar 2016 15:16:27 +0000
Message-ID: <14272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14272
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ignore errors due to strict-overflow warnings; strip clang-only flag on
non-clang builds. Concerning the latter "fix", it's not entirely clear to me why
the -Wno-format-pedantic flag ends up being passed to gcc, the .gyp file appears
to already condition the inclusion of this flag on whether cc=clang.

As per usual, I don't have enough memory for this ...

Ref: https://github.com/NixOS/nixpkgs/issues/13559

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14272
base-commit: c61445357e2a92470bee43a71a10baef1a3196e4
