From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] odbc: begin generalizing over different driver managers
Date: Wed, 07 Dec 2016 01:12:59 +0000
Message-ID: <20960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20960
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] built on nixos
- [x] checked mssql .so with `ldd`
- [x] activated new functionality on system and tested various combinations
- [x] tested that the assertions fire

ODBC drivers are managed by driver managers. Driver managers provide the same
ABI, but driver’s shared objects need to have their dm’s .so baked in.

The nixos module is changed to allow choosing between the older unixODBC dm and
libiodbc. The drivers are then compiled with the correct references.

Additionally, this adds the non-free mssql driver (too many changes, it’s hard
to put in a separate commit).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20960
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
