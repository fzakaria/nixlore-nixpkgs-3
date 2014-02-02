From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] switch-to-configuration.pl: Interact via DBus
Date: Sun, 02 Feb 2014 14:43:44 +0000
Message-ID: <1665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1665
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently switch-to-configuration.pl uses system() calls to interact
with DBus. This can be error prone, especially when we are parsing
output that could change. In this commit, almost all calls to the
systemctl binary have been replaced with equivalent operations via DBus.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1665
base-commit: 31a94915d2532273e3630206a9e13f2e49ce0775
