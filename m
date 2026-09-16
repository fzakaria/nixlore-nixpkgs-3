From: =?utf-8?q?=C3=81lvaro_Navarro?= <a.navarro@um.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] autofirma: init at 1.9
Date: Wed, 16 Sep 2026 15:27:41 +0000
Message-ID: <563948.patch.a1a93b44a105@nixpkgs.nixlore.dev>
In-Reply-To: <563948@nixpkgs.nixlore.dev>
References: <563948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563948/commits/a1a93b44a1054192aff11c9257f8a5ffdee86f47
X-GitHub-Login: vendul0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AutoFirma is the electronic signature client of the Spanish Government
(Cliente @firma suite). Repackage the official Debian release in an FHS
environment. The upstream JARs bundle native code (i386 certutil and JNA
libraries), which is declared in sourceProvenance.

Provide an autofirma-setup wrapper that installs the AutoFirma root
certificate into supported NSS databases, using certutil from nss_latest and
the legacy nss certutil for store compatibility.

Assisted-by: opencode (glm-5.3)
Assisted-by: opencode (gaia/modelo-grande-deepseek-v4.1-flash)
---
 pkgs/by-name/au/autofirma/package.nix         | 1864 +++++++++++++++++
 .../tests/fixtures/NssProviderProbe.java      |  165 ++
 .../tests/fixtures/ProfileProbe.java          |   68 +
 .../tests/fixtures/certutil-observe.sh        |   77 +
 .../autofirma/tests/fixtures/certutil-shim.sh |  173 ++
 .../au/autofirma/tests/fixtures/java-shim.sh  |  108 +
 .../au/autofirma/tests/fixtures/profiles.py   |  357 ++++
 .../au/autofirma/tests/fixtures/pty-run.py    |  166 ++
 .../au/autofirma/tests/fixtures/trust.py      | 1431 +++++++++++++
 .../tests/fixtures/wrapper_contracts.py       | 1800 ++++++++++++++++
 pkgs/by-name/au/autofirma/tests/installed.nix |  162 ++
 .../au/autofirma/tests/nss-provider.nix       |  139 ++
 pkgs/by-name/au/autofirma/tests/profiles.nix  |   29 +
 .../by-name/au/autofirma/tests/shellcheck.nix |   33 +
 pkgs/by-name/au/autofirma/tests/trust.nix     |   53 +
 .../au/autofirma/tests/wrapper-contracts.nix  |   69 +
 16 files changed, 6694 insertions(+)
 create mode 100644 pkgs/by-name/au/autofirma/package.nix
 create mode 100644 pkgs/by-name/au/autofirma/tests/fixtures/NssProviderProbe.java
 create mode 100644 pkgs/by-name/au/autofirma/tests/fixtures/ProfileProbe.java
 create mode 100644 pkgs/by-name/au/autofirma/tests/fixtures/certutil-observe.sh
 create mode 100644 pkgs/by-name/au/autofirma/tests/fixtures/certutil-shim.sh
 create mode 100644 pkgs/by-name/au/autofirma/tests/fixtures/java-shim.sh
 create mode 100644 pkgs/by-name/au/autofirma/tests/fixtures/profiles.py
 create mode 100644 pkgs/by-name/au/autofirma/tests/fixtures/pty-run.py
 create mode 100644 pkgs/by-name/au/autofirma/tests/fixtures/trust.py
 create mode 100644 pkgs/by-name/au/autofirma/tests/fixtures/wrapper_contracts.py
 create mode 100644 pkgs/by-name/au/autofirma/tests/installed.nix
 create mode 100644 pkgs/by-name/au/autofirma/tests/nss-provider.nix
 create mode 100644 pkgs/by-name/au/autofirma/tests/profiles.nix
 create mode 100644 pkgs/by-name/au/autofirma/tests/shellcheck.nix
 create mode 100644 pkgs/by-name/au/autofirma/tests/trust.nix
 create mode 100644 pkgs/by-name/au/autofirma/tests/wrapper-contracts.nix

[nixlore: this patch is 274815 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/au/autofirma/package.nix b/pkgs/by-name/au/autofirma/package.nix
diff --git a/pkgs/by-name/au/autofirma/tests/fixtures/NssProviderProbe.java b/pkgs/by-name/au/autofirma/tests/fixtures/NssProviderProbe.java
diff --git a/pkgs/by-name/au/autofirma/tests/fixtures/ProfileProbe.java b/pkgs/by-name/au/autofirma/tests/fixtures/ProfileProbe.java
diff --git a/pkgs/by-name/au/autofirma/tests/fixtures/certutil-observe.sh b/pkgs/by-name/au/autofirma/tests/fixtures/certutil-observe.sh
diff --git a/pkgs/by-name/au/autofirma/tests/fixtures/certutil-shim.sh b/pkgs/by-name/au/autofirma/tests/fixtures/certutil-shim.sh
diff --git a/pkgs/by-name/au/autofirma/tests/fixtures/java-shim.sh b/pkgs/by-name/au/autofirma/tests/fixtures/java-shim.sh
diff --git a/pkgs/by-name/au/autofirma/tests/fixtures/profiles.py b/pkgs/by-name/au/autofirma/tests/fixtures/profiles.py
diff --git a/pkgs/by-name/au/autofirma/tests/fixtures/pty-run.py b/pkgs/by-name/au/autofirma/tests/fixtures/pty-run.py
diff --git a/pkgs/by-name/au/autofirma/tests/fixtures/trust.py b/pkgs/by-name/au/autofirma/tests/fixtures/trust.py
diff --git a/pkgs/by-name/au/autofirma/tests/fixtures/wrapper_contracts.py b/pkgs/by-name/au/autofirma/tests/fixtures/wrapper_contracts.py
diff --git a/pkgs/by-name/au/autofirma/tests/installed.nix b/pkgs/by-name/au/autofirma/tests/installed.nix
diff --git a/pkgs/by-name/au/autofirma/tests/nss-provider.nix b/pkgs/by-name/au/autofirma/tests/nss-provider.nix
diff --git a/pkgs/by-name/au/autofirma/tests/profiles.nix b/pkgs/by-name/au/autofirma/tests/profiles.nix
diff --git a/pkgs/by-name/au/autofirma/tests/shellcheck.nix b/pkgs/by-name/au/autofirma/tests/shellcheck.nix
diff --git a/pkgs/by-name/au/autofirma/tests/trust.nix b/pkgs/by-name/au/autofirma/tests/trust.nix
diff --git a/pkgs/by-name/au/autofirma/tests/wrapper-contracts.nix b/pkgs/by-name/au/autofirma/tests/wrapper-contracts.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/a1a93b44a1054192aff11c9257f8a5ffdee86f47.patch
