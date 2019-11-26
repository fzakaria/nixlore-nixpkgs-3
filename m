From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] saga: switch to opencv3
Date: Tue, 26 Nov 2019 19:57:42 +0000
Message-ID: <74288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74288
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
opencv2 is essentially EOL and has security concerns

This is a bit of a funny PR, in that the result I'm proposing compiles but doesn't actually work _for me_. But neither did the existing package. While the module compiles fine, in both cases if you observe the startup log it fails to load `lib/saga/libimagery_opencv.so`. Perhaps I'm testing it wrong, so I'm appealing to maintainers @michelk and @mpickering to ask if you _ever_ had the opencv features working for `saga`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/74288
base-commit: d973a1d6f2677a9a3bffaa9909fac41dc0bc78d5
