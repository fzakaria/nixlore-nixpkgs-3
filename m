From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Python on Darwin: Don't depend on glibcLocales
Date: Mon, 29 Sep 2014 12:30:01 +0000
Message-ID: <4318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4318
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

glibcLocales isn't supported on Darwin any more, and as such it should not be used as a dependency.

Not sure if this is the best way to fix it; perhaps the package should be made optional in top-level instead (https://github.com/NixOS/nixpkgs/blob/93fd8fb3a54b21e836b5e06acff0ddb1dbc20d4b/pkgs/top-level/all-packages.nix#L5004 but I'm not sure how to make a derivation optional), or perhaps it should create an empty dir structure on Darwin.

anyway this removes some duplication, so it's good to apply in any case :grin:

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4318
base-commit: 21c12b40652d4aee0f3b58bcd8993c66733f9bbe
