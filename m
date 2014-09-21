From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Review PR in travis with nox-review
Date: Sun, 21 Sep 2014 19:23:40 +0000
Message-ID: <4195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4195
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR enable the use of travis for pull requests.

For each pull requests, each package that is modified by the pull requests (has a different path) is rebuild to check nothing is broken.

One example of the result can be found here: https://github.com/madjar/nixpkgs/pull/1, https://travis-ci.org/madjar/nixpkgs/builds/35873590.

Also, for each commit, the full expression is evaluated, in order to provide fast feedback on broken evaluation (because broken evaluation lead to wrongly failed PR).

This PR should only be merged by a repo admin, who should then activate travis for nixpkgs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4195
base-commit: c8ba9e285aee618663294e44b76cb868af6711dd
