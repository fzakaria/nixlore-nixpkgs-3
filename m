From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nix-prefetch-git: pull all tags from remote when checkouting by revision
Date: Fri, 11 Sep 2015 10:19:14 +0000
Message-ID: <9790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9790
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes fetching for a nasty combination:
1. To be checkouted is a revision which corresponds to a tag in form "<tag>^{}".
2. This revision is not fetched by default.

I've stumbled upon this while trying to fetch Julia's complete package repository.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9790
base-commit: 9681e04d5851d49f98bcdc2aed215ffdc68ace4e
