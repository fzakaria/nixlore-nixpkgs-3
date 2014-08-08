From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Fix virtualenvwrapper shell scripts
Date: Fri, 08 Aug 2014 15:43:55 +0000
Message-ID: <3495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3495
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request fixes the broken shell scripts. From now on it is possible to call `source virtualenvwrapper.sh` in your shell and virtualenvwrapper is working as expected (e.g. no more `nix-shell -p pythonPackages.python pythonPackages.virtualenvwrapper`)

This might look like a dirty hack but we can't use the makeWrapper function because the wrapped file were then called via "exec". The virtualenvwrapper shell scripts aren't normal executables. Instead, the user has to evaluate them. However, if we really use makeWrapper and call `source virtualenvwrapper.sh`, the current shell quits immediately.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3495
base-commit: 45b9b6f2cf7c6c03e7ef22a2c574fe81da797412
