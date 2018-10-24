From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] enable PYTHONVERBOSE
Date: Wed, 24 Oct 2018 17:26:23 +0000
Message-ID: <49055.patch.b429c75f68d8@nixpkgs.nixlore.dev>
In-Reply-To: <49055@nixpkgs.nixlore.dev>
References: <49055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49055/commits/b429c75f68d8a8d70ac59c9ad8ef8300f960015a
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyarrow/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyarrow/default.nix b/pkgs/development/python-modules/pyarrow/default.nix
index 60bf3152b149..f105a4939bc5 100644
--- a/pkgs/development/python-modules/pyarrow/default.nix
+++ b/pkgs/development/python-modules/pyarrow/default.nix
@@ -53,6 +53,8 @@ buildPythonPackage rec {
     sed -i '1iimport sys; print(sys.path.pop(0))' nix_run_setup
   '';
 
+PYTHONVERBOSE=1;
+
   ARROW_HOME = _arrow-cpp;
   PARQUET_HOME = _parquet-cpp;
 
@@ -62,7 +64,7 @@ buildPythonPackage rec {
     description = "A cross-language development platform for in-memory data";
     homepage = https://arrow.apache.org/;
     license = lib.licenses.asl20;
-    platforms = platforms.unix;
+    platforms = platforms.darwin;
     maintainers = with lib.maintainers; [ veprbl ];
   };
 }
