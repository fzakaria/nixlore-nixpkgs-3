From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] wip
Date: Wed, 24 Oct 2018 17:26:15 +0000
Message-ID: <49055.patch.364a47694a47@nixpkgs.nixlore.dev>
In-Reply-To: <49055@nixpkgs.nixlore.dev>
References: <49055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49055/commits/364a47694a47f9874bfb508e986ab92c0f5b166e
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyarrow/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyarrow/default.nix b/pkgs/development/python-modules/pyarrow/default.nix
index 1c2cb4a7643d..1b5f7a4a4e48 100644
--- a/pkgs/development/python-modules/pyarrow/default.nix
+++ b/pkgs/development/python-modules/pyarrow/default.nix
@@ -48,8 +48,14 @@ buildPythonPackage rec {
     # when it is not intended to be imported at all
     rm pyarrow/tests/deserialize_buffer.py
     substituteInPlace pyarrow/tests/test_feather.py --replace "test_deserialize_buffer_in_different_process" "_disabled"
+
+set -x
+env
+cat nix_run_setup
   '';
 
+#  preFixup = "set -x";
+
   ARROW_HOME = _arrow-cpp;
   PARQUET_HOME = _parquet-cpp;
 
@@ -59,7 +65,7 @@ buildPythonPackage rec {
     description = "A cross-language development platform for in-memory data";
     homepage = https://arrow.apache.org/;
     license = lib.licenses.asl20;
-    platforms = platforms.unix;
+    platforms = platforms.darwin;
     maintainers = with lib.maintainers; [ veprbl ];
   };
 }
