From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] commonmark -> org
Date: Tue, 29 Oct 2019 12:01:17 +0000
Message-ID: <72244.patch.5d649a55d9ea@nixpkgs.nixlore.dev>
In-Reply-To: <72244@nixpkgs.nixlore.dev>
References: <72244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72244/commits/5d649a55d9ea83ab5b08c0dca3f921877addc25b
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/afl/README.md  | 19 -------------------
 pkgs/tools/security/afl/README.org | 18 ++++++++++++++++++
 2 files changed, 18 insertions(+), 19 deletions(-)
 delete mode 100644 pkgs/tools/security/afl/README.md
 create mode 100644 pkgs/tools/security/afl/README.org

diff --git a/pkgs/tools/security/afl/README.md b/pkgs/tools/security/afl/README.md
deleted file mode 100644
index 0b0d4e80fbca..000000000000
--- a/pkgs/tools/security/afl/README.md
+++ /dev/null
@@ -1,19 +0,0 @@
-Updating the QEMU patches
-=========================
-
-When updating to the latest American Fuzzy Lop, make sure to check for
-any new patches to qemu for binary fuzzing support:
-
-https://github.com/mirrorer/afl/tree/master/qemu_mode
-
-Be sure to check the build script and make sure it's also using the
-right QEMU version and options in `qemu.nix`:
-
-https://github.com/mirrorer/afl/blob/master/qemu_mode/build_qemu_support.sh
-
-`afl-config.h`, `afl-types.h`, and `afl-qemu-cpu-inl.h` are part of
-the afl source code, and copied from `config.h`, `types.h` and
-`afl-qemu-cpu-inl.h` appropriately. These files and the QEMU patches
-need to be slightly adjusted to fix their `#include`s (the patches
-try to otherwise include files like `../../config.h` which causes the
-build to fail).
diff --git a/pkgs/tools/security/afl/README.org b/pkgs/tools/security/afl/README.org
new file mode 100644
index 000000000000..a4ee88e2cae8
--- /dev/null
+++ b/pkgs/tools/security/afl/README.org
@@ -0,0 +1,18 @@
+* Updating the QEMU patches
+
+When updating to the latest American Fuzzy Lop, make sure to check for
+any new patches to qemu for binary fuzzing support:
+
+https://github.com/mirrorer/afl/tree/master/qemu_mode
+
+Be sure to check the build script and make sure it's also using the
+right QEMU version and options in =qemu.nix=:
+
+https://github.com/mirrorer/afl/blob/master/qemu_mode/build_qemu_support.sh
+
+=afl-config.h=, =afl-types.h=, and =afl-qemu-cpu-inl.h= are part of the
+afl source code, and copied from =config.h=, =types.h= and
+=afl-qemu-cpu-inl.h= appropriately. These files and the QEMU patches
+need to be slightly adjusted to fix their =#include=s (the patches try
+to otherwise include files like =../../config.h= which causes the build
+to fail).
