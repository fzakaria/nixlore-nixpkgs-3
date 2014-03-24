From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bsdiff: adopt and clean up
Date: Mon, 24 Mar 2014 22:45:06 +0000
Message-ID: <2024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2024
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bonus: now goes from broken to working! I'm pretty sure the last expression
didn't actually properly fix the (broken) installation step. Anyway,
it's easier to just build the programs directly than hacking the BSD
makefile with `sed` or whatever.

This should also fix the build of bsdiff for Darwin that I saw fail on
Hydra, due to a missing include (patch taken from Homebrew).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2024
base-commit: c704f6bb4e884c5c5670f08dd3f5daedd18d5772
