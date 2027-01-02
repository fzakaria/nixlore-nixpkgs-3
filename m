From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mimalloc: fix darwin build
Date: Sat, 02 Jan 2027 14:01:16 +0000
Message-ID: <610631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610631
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mimalloc 3.7.3 interposes `malloc_type_*`, which the 14.4 SDK marks as unavailable. Use the 15 SDK on darwin.

Built `mimalloc` on aarch64-darwin (tests pass). Also fixes the darwin failures seen in #609506.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/610631
base-commit: a89b66bc0422401d627f3597a3b5a5f61a11d881
