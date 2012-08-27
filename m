From: "aforemny" <aforemny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] Add package: plowshare-git20120807
Date: Mon, 27 Aug 2012 09:01:22 +0000
Message-ID: <117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds plowshare to Nixpkgs. I built and tested it locally and it is working fine for me. However, I am wondering if the Nix expression is correct.

plowshare is just a bunch of Bash scripts which call other programs, e.g. curl. Mind that curl is _not_ mentioned in plowshare's dependencies. I didn't perform any wrapping of the shell scripts. Does this make the Nix expression impure? What is the recommended way to improve this?

I was expecting that plowshare wouldn't work at all, but even after removing curl from my user account in NixOS it apparently picked up the right binaries. So I am a little confused if I should patch anything at all.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/117
base-commit: 66bb38cce3c8498ff9135a46566f7b645953e53d
