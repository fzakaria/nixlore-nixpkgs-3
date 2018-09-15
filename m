From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.pyodbc: fix build
Date: Sat, 15 Sep 2018 15:47:22 +0000
Message-ID: <46703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46703
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

ZHF #45960.
Build failed with libiodbc after pyodbc 4.0.23->4.0.24 update: https://hydra.nixos.org/build/80724929.

To fix, build with unixODBC instead of libiodbc, see discussion in https://github.com/mkleehammer/pyodbc/issues/444

###### Things done

- [x] Built in a sandbox on NixOS

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46703
base-commit: 76051c1ef605bb20e7f33eeb4ebdc62a60629915
