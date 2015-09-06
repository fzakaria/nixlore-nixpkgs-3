From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] taskjuggler: add 3.5.0, keep 2.4.3
Date: Sun, 06 Sep 2015 04:37:04 +0000
Message-ID: <9672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9672
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Taskjuggler is a rewrite of the 2.x series in Ruby.  I wanted this since Org mode's Taskjuggler export is for tj3 by default (although it supports both), and that what I am using over on Gentoo.  Version 3 doesn't have the Qt UI from version 2.

What's the policy for changing attribute names of packages, or for that matter, for versioned attribute (or directory) names?  Would it be better to give tj3 the 'taskjuggler' attribute name, and rename the older one, since I assume most people would want the new package?

Tested via Org's export.  It exports successfully, despite Emacs thinking it failed because of a Ruby warning that gets written to stderr (despite the exit status being 0) -- there's a duplicate key in a hash in some code, and I didn't see how to patch it out with the new Ruby builder tooling.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9672
base-commit: d5c27859b45a1a6743e2b901b9d40b48e6f810ec
