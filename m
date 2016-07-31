From: "Chris Martin" <ch.martin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fake-wget: init at 1.0
Date: Sun, 31 Jul 2016 01:42:47 +0000
Message-ID: <17392.patch.5bbe9ffb0f43@nixpkgs.nixlore.dev>
In-Reply-To: <17392@nixpkgs.nixlore.dev>
References: <17392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17392/commits/5bbe9ffb0f438acaff1d5eefb91790816bf09430
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/fake-wget/default.nix  | 35 ++++++++++++++++++++
 pkgs/tools/networking/fake-wget/fake-wget.sh |  8 +++++
 pkgs/top-level/all-packages.nix              |  2 ++
 3 files changed, 45 insertions(+)
 create mode 100644 pkgs/tools/networking/fake-wget/default.nix
 create mode 100644 pkgs/tools/networking/fake-wget/fake-wget.sh

diff --git a/pkgs/tools/networking/fake-wget/default.nix b/pkgs/tools/networking/fake-wget/default.nix
new file mode 100644
index 000000000000..e4e2946c30a1
--- /dev/null
+++ b/pkgs/tools/networking/fake-wget/default.nix
@@ -0,0 +1,35 @@
+{ stdenv, lib, ... }:
+
+stdenv.mkDerivation rec {
+
+  name = "fake-wget-1.0";
+
+  src = ./fake-wget.sh;
+
+  phases = [ "installPhase" ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp -v $src $out/bin/wget
+    chmod +x $out/bin/wget
+  '';
+
+  meta = {
+
+    description = "A fake wget implementation that does nothing";
+
+    longDescription = ''
+      Provides an executable called "wget" which prints a message and halts
+      with exit code 1. This is intended for use with builds where the
+      configure phase fails if it can't find wget, but where you want a
+      deterministic build where nothing should actually be fetched from the
+      network.
+    '';
+
+    license = with lib.licenses; [ free ];
+
+    maintainers = with lib.maintainers; [ chris-martin ];
+
+  };
+
+}
diff --git a/pkgs/tools/networking/fake-wget/fake-wget.sh b/pkgs/tools/networking/fake-wget/fake-wget.sh
new file mode 100644
index 000000000000..7b6c120bd382
--- /dev/null
+++ b/pkgs/tools/networking/fake-wget/fake-wget.sh
@@ -0,0 +1,8 @@
+#!/usr/bin/env bash
+
+echo "fake-wget is refusing to execute this command:"
+echo ""
+echo "    wget $*"
+echo ""
+
+exit 1
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ac96ea3448fc..ccdc7df17e53 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4062,6 +4062,8 @@ in
     libpsl = null;
   };
 
+  fake-wget = callPackage ../tools/networking/fake-wget {};
+
   which = callPackage ../tools/system/which { };
 
   wicd = callPackage ../tools/networking/wicd { };
