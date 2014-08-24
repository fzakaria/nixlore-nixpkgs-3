From: "Mikey Ariel" <mariel@redhat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Re-chunking and organizing the Nixpkgs manual
Date: Sun, 24 Aug 2014 17:20:13 +0000
Message-ID: <3767.patch.08a78f2fb192@nixpkgs.nixlore.dev>
In-Reply-To: <3767@nixpkgs.nixlore.dev>
References: <3767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3767/commits/08a78f2fb1929149e9b592b75c9a4ac00d7a15e5
X-GitHub-Login: thatdocslady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/coding-conventions.xml                    |  603 --------
 doc/coding-conventions/coding-conventions.xml |   15 +
 .../conventions-hierarchy.xml                 |  284 ++++
 .../conventions-organization.xml              |   18 +
 .../conventions-package-names.xml             |   75 +
 .../conventions-package-naming.xml            |   75 +
 doc/coding-conventions/conventions-syntax.xml |  206 +++
 .../conventions-versioning.xml                |   37 +
 doc/default.nix                               |    2 +-
 doc/introduction.xml                          |   21 -
 doc/language-support.xml                      |  333 -----
 doc/language-support/language-java.xml        |   85 ++
 doc/language-support/language-perl.xml        |  184 +++
 doc/language-support/language-python.xml      |   46 +
 doc/language-support/language-support.xml     |   28 +
 doc/manual.xml                                |   42 +-
 doc/meta.xml                                  |  264 ----
 doc/meta/meta-licenses.xml                    |   64 +
 doc/meta/meta-overview.xml                    |   86 ++
 doc/meta/meta-standard.xml                    |  122 ++
 doc/meta/meta.xml                             |   15 +
 doc/old/release-notes.xml                     |  733 ++++++++++
 doc/package-notes.xml                         |  223 ---
 doc/package-notes/package-linux-kernel.xml    |  128 ++
 doc/package-notes/package-notes.xml           |   31 +
 doc/package-notes/package-xorg.xml            |   59 +
 doc/quick-start.xml                           |  234 ----
 doc/quickstart/adding-package.xml             |  265 ++++
 doc/quickstart/quick-start.xml                |   15 +
 doc/release-notes.xml                         |  733 ----------
 doc/stdenv.xml                                | 1211 -----------------
 doc/stdenv/attributes-stdenv.xml              |   52 +
 doc/stdenv/build-phase.xml                    |   88 ++
 doc/stdenv/building-packages-stdenv.xml       |  113 ++
 doc/stdenv/check-phase.xml                    |   64 +
 doc/stdenv/configure-phase.xml                |   92 ++
 doc/stdenv/controlling-phases.xml             |   88 ++
 doc/stdenv/distribution-phase.xml             |   60 +
 doc/stdenv/fixup-phase.xml                    |  127 ++
 doc/stdenv/install-phase.xml                  |   59 +
 doc/stdenv/package-setup-hooks.xml            |  103 ++
 doc/stdenv/patch-phase.xml                    |   46 +
 doc/stdenv/phases-stdenv.xml                  |   34 +
 doc/stdenv/purity-nixpkgs.xml                 |   20 +
 doc/stdenv/shell-functions-stdenv.xml         |  153 +++
 doc/stdenv/stdenv.xml                         |   29 +
 doc/stdenv/tools-stdenv.xml                   |   57 +
 doc/stdenv/unpack-phase.xml                   |  109 ++
 48 files changed, 3897 insertions(+), 3634 deletions(-)
 delete mode 100644 doc/coding-conventions.xml
 create mode 100644 doc/coding-conventions/coding-conventions.xml
 create mode 100644 doc/coding-conventions/conventions-hierarchy.xml
 create mode 100644 doc/coding-conventions/conventions-organization.xml
 create mode 100644 doc/coding-conventions/conventions-package-names.xml
 create mode 100644 doc/coding-conventions/conventions-package-naming.xml
 create mode 100644 doc/coding-conventions/conventions-syntax.xml
 create mode 100644 doc/coding-conventions/conventions-versioning.xml
 delete mode 100644 doc/introduction.xml
 delete mode 100644 doc/language-support.xml
 create mode 100644 doc/language-support/language-java.xml
 create mode 100644 doc/language-support/language-perl.xml
 create mode 100644 doc/language-support/language-python.xml
 create mode 100644 doc/language-support/language-support.xml
 delete mode 100644 doc/meta.xml
 create mode 100644 doc/meta/meta-licenses.xml
 create mode 100644 doc/meta/meta-overview.xml
 create mode 100644 doc/meta/meta-standard.xml
 create mode 100644 doc/meta/meta.xml
 create mode 100644 doc/old/release-notes.xml
 delete mode 100644 doc/package-notes.xml
 create mode 100644 doc/package-notes/package-linux-kernel.xml
 create mode 100644 doc/package-notes/package-notes.xml
 create mode 100644 doc/package-notes/package-xorg.xml
 delete mode 100644 doc/quick-start.xml
 create mode 100644 doc/quickstart/adding-package.xml
 create mode 100644 doc/quickstart/quick-start.xml
 delete mode 100644 doc/release-notes.xml
 delete mode 100644 doc/stdenv.xml
 create mode 100644 doc/stdenv/attributes-stdenv.xml
 create mode 100644 doc/stdenv/build-phase.xml
 create mode 100644 doc/stdenv/building-packages-stdenv.xml
 create mode 100644 doc/stdenv/check-phase.xml
 create mode 100644 doc/stdenv/configure-phase.xml
 create mode 100644 doc/stdenv/controlling-phases.xml
 create mode 100644 doc/stdenv/distribution-phase.xml
 create mode 100644 doc/stdenv/fixup-phase.xml
 create mode 100644 doc/stdenv/install-phase.xml
 create mode 100644 doc/stdenv/package-setup-hooks.xml
 create mode 100644 doc/stdenv/patch-phase.xml
 create mode 100644 doc/stdenv/phases-stdenv.xml
 create mode 100644 doc/stdenv/purity-nixpkgs.xml
 create mode 100644 doc/stdenv/shell-functions-stdenv.xml
 create mode 100644 doc/stdenv/stdenv.xml
 create mode 100644 doc/stdenv/tools-stdenv.xml
 create mode 100644 doc/stdenv/unpack-phase.xml

[nixlore: this patch is 278358 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/doc/coding-conventions.xml b/doc/coding-conventions.xml
diff --git a/doc/coding-conventions/coding-conventions.xml b/doc/coding-conventions/coding-conventions.xml
diff --git a/doc/coding-conventions/conventions-hierarchy.xml b/doc/coding-conventions/conventions-hierarchy.xml
diff --git a/doc/coding-conventions/conventions-organization.xml b/doc/coding-conventions/conventions-organization.xml
diff --git a/doc/coding-conventions/conventions-package-names.xml b/doc/coding-conventions/conventions-package-names.xml
diff --git a/doc/coding-conventions/conventions-package-naming.xml b/doc/coding-conventions/conventions-package-naming.xml
diff --git a/doc/coding-conventions/conventions-syntax.xml b/doc/coding-conventions/conventions-syntax.xml
diff --git a/doc/coding-conventions/conventions-versioning.xml b/doc/coding-conventions/conventions-versioning.xml
diff --git a/doc/default.nix b/doc/default.nix
diff --git a/doc/introduction.xml b/doc/introduction.xml
diff --git a/doc/language-support.xml b/doc/language-support.xml
diff --git a/doc/language-support/language-java.xml b/doc/language-support/language-java.xml
diff --git a/doc/language-support/language-perl.xml b/doc/language-support/language-perl.xml
diff --git a/doc/language-support/language-python.xml b/doc/language-support/language-python.xml
diff --git a/doc/language-support/language-support.xml b/doc/language-support/language-support.xml
diff --git a/doc/manual.xml b/doc/manual.xml
diff --git a/doc/meta.xml b/doc/meta.xml
diff --git a/doc/meta/meta-licenses.xml b/doc/meta/meta-licenses.xml
diff --git a/doc/meta/meta-overview.xml b/doc/meta/meta-overview.xml
diff --git a/doc/meta/meta-standard.xml b/doc/meta/meta-standard.xml
diff --git a/doc/meta/meta.xml b/doc/meta/meta.xml
diff --git a/doc/old/release-notes.xml b/doc/old/release-notes.xml
diff --git a/doc/package-notes.xml b/doc/package-notes.xml
diff --git a/doc/package-notes/package-linux-kernel.xml b/doc/package-notes/package-linux-kernel.xml
diff --git a/doc/package-notes/package-notes.xml b/doc/package-notes/package-notes.xml
diff --git a/doc/package-notes/package-xorg.xml b/doc/package-notes/package-xorg.xml
diff --git a/doc/quick-start.xml b/doc/quick-start.xml
diff --git a/doc/quickstart/adding-package.xml b/doc/quickstart/adding-package.xml
diff --git a/doc/quickstart/quick-start.xml b/doc/quickstart/quick-start.xml
diff --git a/doc/release-notes.xml b/doc/release-notes.xml
diff --git a/doc/stdenv.xml b/doc/stdenv.xml
diff --git a/doc/stdenv/attributes-stdenv.xml b/doc/stdenv/attributes-stdenv.xml
diff --git a/doc/stdenv/build-phase.xml b/doc/stdenv/build-phase.xml
diff --git a/doc/stdenv/building-packages-stdenv.xml b/doc/stdenv/building-packages-stdenv.xml
diff --git a/doc/stdenv/check-phase.xml b/doc/stdenv/check-phase.xml
diff --git a/doc/stdenv/configure-phase.xml b/doc/stdenv/configure-phase.xml
diff --git a/doc/stdenv/controlling-phases.xml b/doc/stdenv/controlling-phases.xml
diff --git a/doc/stdenv/distribution-phase.xml b/doc/stdenv/distribution-phase.xml
diff --git a/doc/stdenv/fixup-phase.xml b/doc/stdenv/fixup-phase.xml
diff --git a/doc/stdenv/install-phase.xml b/doc/stdenv/install-phase.xml
diff --git a/doc/stdenv/package-setup-hooks.xml b/doc/stdenv/package-setup-hooks.xml
diff --git a/doc/stdenv/patch-phase.xml b/doc/stdenv/patch-phase.xml
diff --git a/doc/stdenv/phases-stdenv.xml b/doc/stdenv/phases-stdenv.xml
diff --git a/doc/stdenv/purity-nixpkgs.xml b/doc/stdenv/purity-nixpkgs.xml
diff --git a/doc/stdenv/shell-functions-stdenv.xml b/doc/stdenv/shell-functions-stdenv.xml
diff --git a/doc/stdenv/stdenv.xml b/doc/stdenv/stdenv.xml
diff --git a/doc/stdenv/tools-stdenv.xml b/doc/stdenv/tools-stdenv.xml
diff --git a/doc/stdenv/unpack-phase.xml b/doc/stdenv/unpack-phase.xml

The whole patch: https://github.com/NixOS/nixpkgs/commit/08a78f2fb1929149e9b592b75c9a4ac00d7a15e5.patch
