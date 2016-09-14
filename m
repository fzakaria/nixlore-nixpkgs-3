From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] androidenv: update packages
Date: Wed, 14 Sep 2016 16:41:47 +0000
Message-ID: <18591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18591
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

updates
###### Things done
- Built on platform(s)
  - [x] NixOS
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

build-tools      25.1.7 -> 25.2.2
sdk-tools        23.0.1 -> 24.0.2
platform-tools   24 -> 24.0.2

---

Things not working: various shell scripts have `/bin/ls`, emulator avd's don't work.
Unsure if this was so previously.

---

Most build-tools binaries are now ELF64. Reworked the patching routine to be more simplified: Find all executables and shared objects, patching them with interpreter and rpath the same way.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18591
base-commit: 068106cf6a985b5ea5755d0bbad31f941804b62c
