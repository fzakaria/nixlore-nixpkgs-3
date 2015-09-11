From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] jitsi: patch RPATHs for missing libraries
Date: Fri, 11 Sep 2015 02:33:29 +0000
Message-ID: <9785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9785
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Jitsi bundles some .so files for Linux that need RPATHs to function correctly.  Otherwise, Jitsi will still start (if installed in a user environment, #9754), but with missing functionality, for example without audio because no audio libraries are found.

CC @edwtjo as the maintainer of openjdk8: Is it alright for me to add an `architecture` passthru variable as there is in the openjdk7 expression (openjdk/default.nix)?  Could you please confirm that this is still valid (and in particular, the name of the i386 directory)?  I'm running 64-bit and haven't tested with a 32-bit system.  Also, `jdk.jre.home` has the same value as `jdk.home`, is using `jdk.jre.home` preferred?

Thanks.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9785
base-commit: 54ced3be71424cd9d929826929551764b0b1fa2c
