From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] glibc: enable stackprotection hardening
Date: Mon, 12 Sep 2016 00:42:32 +0000
Message-ID: <18522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18522
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enables previously manually disabled stackprotector (https://github.com/NixOS/nixpkgs/pull/1) and stackguard randomization.

From https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=511811:

> If glibc is built with the --enable-stackguard-randomization option, each application gets a random canary value (at runtime) from /dev/urandom. If --enable-stackguard-randomization is absent, applications get a static canary value of "0xff0a0000". This is very unfortunate, because the attacker may be able to bypass the stack protection mechanism, by placing those 4 bytes in the canary word, before the actual canary check is performed (for example in memcpy-based buffer overflows).

@domenkozar Provided it doesn't break any builds, can we maybe get it into 16.09? We missed this in #12895 and we feel it's important. Unfortunately a full rebuild is required. :disappointed:

cc @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18522
base-commit: e0b5eef4e7d21d0a914e248635f1f9360772a6d9
