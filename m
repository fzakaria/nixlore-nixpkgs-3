From: "jschlumpp" <jschlumpp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] glibc: Fixed a warning caused by the "nix-locale-archive.patch" patch.
Date: Thu, 14 May 2015 12:29:16 +0000
Message-ID: <7843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7843
X-GitHub-Login: jschlumpp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If a function shouldn't accept any parameters, use "(void)" instead of "()". GCC emits a warning and causes the build to fail if "-Werror" is passed.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7843
base-commit: e995f971ae13fa7bd2dab979faadcec601256a41
