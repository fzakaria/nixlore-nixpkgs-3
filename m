From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] glibcLocales: cleaner environment handling
Date: Mon, 29 Sep 2014 16:36:54 +0000
Message-ID: <4320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4320
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A continuation/re-imagining of #4318, trying to make it cleaner.
- make pkgs attribute null on unsupported Darwin platform
- add setup hook to provide much-duplicated environment variable

This way, builds should find the locale archive when they add `pkgs.glibcLocales` to `buildInputs`.

My only problem is that I wasn't able to test this on Linux yet. On Darwin it works fine, since it just removes everything :grin:. I mocked the glibcLocales build and it did create the proper setup-hook with the correct path.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4320
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
