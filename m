From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coreutils: skip tests that fail due to setgid usage
Date: Wed, 28 Jun 2017 19:34:16 +0000
Message-ID: <26938.patch.62b36a746783@nixpkgs.nixlore.dev>
In-Reply-To: <26938@nixpkgs.nixlore.dev>
References: <26938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26938/commits/62b36a74678300f878405230edbf6ffc9e114346
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/coreutils/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
index 71fc791872f8..b2b4c0c7e433 100644
--- a/pkgs/tools/misc/coreutils/default.nix
+++ b/pkgs/tools/misc/coreutils/default.nix
@@ -32,6 +32,9 @@ stdenv.mkDerivation rec {
     sed '2i echo Skipping cp sparse test && exit 0' -i ./tests/cp/sparse.sh
     sed '2i echo Skipping rm deep-2 test && exit 0' -i ./tests/rm/deep-2.sh
     sed '2i echo Skipping du long-from-unreadable test && exit 0' -i ./tests/du/long-from-unreadable.sh
+  '' + ''
+    sed '2i echo Skipping install-C test && exit 0' -i ./tests/install/install-C.sh
+    sed '2i echo Skipping chmod setgid && exit 0' -i ./tests/chmod/setgid.sh
   '';
 
   outputs = [ "out" "info" ];
