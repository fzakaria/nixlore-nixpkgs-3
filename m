From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dockerTools: make tars deterministic
Date: Thu, 14 Apr 2016 23:35:54 +0000
Message-ID: <14711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14711
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There were two sources of non-determinisim coming into the images. The first was tar mtimes, the second was pigz/gzip times.

An example image now passes with the --check flag.

---

Reviewers: do we have existing things which handle tar and gzip non-determinism? Are the dockerTools just not triggering the right fixups?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14711
base-commit: 8779e0f2741bb3ae2aaf3b85baa35c9d31a4754b
