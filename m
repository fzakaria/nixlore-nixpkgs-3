From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] udev service: generate hwdb database from all udev packages
Date: Sun, 31 Jan 2016 15:24:45 +0000
Message-ID: <12724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12724
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this a proper hwdb database should be generated from `services.udev.packages`. Because many `hwdb` files are contained in `udev` package itself, it was added to `services.udev.packages` (why wasn't it there, anyway?). Also we now don't dynamically regenerate `hwdb.bin` in activatiion script, which is a Good Thing IMO.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12724
base-commit: d2d9b7a7bccfcf428e133f83bc036d0d5ed2c866
