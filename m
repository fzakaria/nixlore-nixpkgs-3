From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nix-prefetch-git: set deepClone if leaveDotGit is set
Date: Sun, 07 Dec 2014 20:04:41 +0000
Message-ID: <5252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5252
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without deepClone, things like "git describe" doesn't work. To make
leaveDotGit more useful, this commit enables deepClone if leaveDotGit is
set.

You can still disable deepClone by adding --no-deepClone after the
--leave-dotGit flag. No such option exist for fetchgit though, but I
think there is little reason to skip the deepClone if you have
set leaveDotGit.

Update the hash of libcouchbase, the only package in nixpkgs that uses
leaveDotGit.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5252
base-commit: 07ce825a4ef00110c5f93447268f1779fe133074
