From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: Per RFC45, remove all unquoted URLs
Date: Wed, 01 Apr 2020 01:22:08 +0000
Message-ID: <83909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83909
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Per [RFC45](https://github.com/NixOS/rfcs/pull/45), unquoted URL syntax is deprecated.  Unfortunately, I was unaware of this, and myself along with probably many other newer contributors really form habits around packages that are already in the repository.

So this pull request aims to clean up the vast majority of these unquoted strings.  So that people learning learn the newer habits, and so that when an automated message comes along, we won't all be drowning in warnings.

This pull request should contain no changes other than quoting previously unquoted strings.  If you see something in this PR that does not fit that criteria, please flag me, and I'll fix it.  Because this is only fixing quotes on strings, this change should not actually cause any rebuilds, if it does, that is also a bug.

Unfortunately, while I have performed various sorts of static analysis on this PR, it is far too large for any single person to verify and test.  I also expect it to need to be fixed for merge conflicts.  If you are a maintainer interested in merging this PR, please flag me down on IRC, and I'll fix up the latest merge conflicts for you right before you want to merge.  I will also keep it refreshed at a rate of at least once per day while under review.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/83909
base-commit: 87d321776199bdeb1febfffebac3d496644bd5db
