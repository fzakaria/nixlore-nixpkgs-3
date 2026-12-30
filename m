From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] parallel: add updateScript
Date: Wed, 30 Dec 2026 18:47:10 +0000
Message-ID: <609532.patch.550b0765fc10@nixpkgs.nixlore.dev>
In-Reply-To: <609532@nixpkgs.nixlore.dev>
References: <609532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609532/commits/550b0765fc10ec5501d8ea8f14c4e4db6b82e862
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/parallel/package.nix | 1 +
 pkgs/by-name/pa/parallel/update.sh   | 9 +++++++++
 2 files changed, 10 insertions(+)
 create mode 100755 pkgs/by-name/pa/parallel/update.sh

diff --git a/pkgs/by-name/pa/parallel/package.nix b/pkgs/by-name/pa/parallel/package.nix
index a2c4396cbc15..86608ca52eec 100644
--- a/pkgs/by-name/pa/parallel/package.nix
+++ b/pkgs/by-name/pa/parallel/package.nix
@@ -59,6 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
   # There aren't any checks shipped.
   doCheck = false;
 
+  passthru.updateScript = ./update.sh;
   meta = {
     description = "Shell tool for executing jobs in parallel";
     longDescription = ''
diff --git a/pkgs/by-name/pa/parallel/update.sh b/pkgs/by-name/pa/parallel/update.sh
new file mode 100755
index 000000000000..8ffc5fc40fe7
--- /dev/null
+++ b/pkgs/by-name/pa/parallel/update.sh
@@ -0,0 +1,9 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl nix-update
+
+set -euo pipefail
+
+version=$(curl -fL https://ftp.gnu.org/gnu/parallel/parallel-latest.tar.bz2 | tar -tjf - | sed  -n '1{s|/.*||; s|^parallel-||; p;}')
+
+echo "version >> $version"
+nix-update parallel --version "$version"
