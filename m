From: "oneingan" <oneingan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Help: Bisq, openjdk, libcrypto and gnome2 deps
Date: Mon, 11 Nov 2019 20:01:39 +0000
Message-ID: <73246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73246
X-GitHub-Login: oneingan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm trying to package Bisq, a Java OpenJFX decentralized P2P exchange. Then only way to make work is getting rid of gnome2.gnome_vfs dependency in Java openjdk11 derivation.

If not, the app crash when try to use sha256_update method in libcrypto.so.1.0.0.

So the main question is

why openjdk is still using deprecated gnome2 dependencies? https://github.com/NixOS/nixpkgs/issues/39976
can we get rid of them?

Also if I override `enableGnome2` as `false`, java compiles without gtk (2 or 3) libraries and fails to run any GUI application. Is this expected behavior?

cc: @edwtjo as openjdk package maintainer.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73246
