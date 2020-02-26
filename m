From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/git-daemon: only create git user if it will be used
Date: Wed, 26 Feb 2020 13:08:41 +0000
Message-ID: <81118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81118
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This was broken in 1d61efb7f177f7b70c467ab4940fde0a3481d4dc, but it doesn't make sense to create the git user iff it will not be used.

A fix for this regression needs to be backported to 20.03.

I added a test that passes with this PR, and would fail without it. It's my first test, let me know if I did something wrong.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/81118
base-commit: bee470ef9a8dc8af085e89135be94875552198f7
