From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Pass platform specific find flags for executables (needed by darwin)
Date: Sat, 05 Sep 2015 12:00:28 +0000
Message-ID: <9667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9667
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Resolved TL;DR: works in the staging branch now.**

Introduces findExecutablesFlags as a variable which can be used to customize
the parameters for platform. So far used for darwin because it uses a find
which does not support "-perms /0100" whereas cygwin does not support "-perms
+0100" anymore.

Rebased on staging and stripped down version of https://github.com/NixOS/nixpkgs/pull/9666
Trying to address https://github.com/NixOS/nixpkgs/issues/9044

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9667
base-commit: c6f689f951eb45d9d7ca4a47ca0eeb1949bfe2af
