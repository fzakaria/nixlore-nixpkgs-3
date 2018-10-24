From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] wip
Date: Wed, 24 Oct 2018 17:26:24 +0000
Message-ID: <49055.patch.bddebbd20645@nixpkgs.nixlore.dev>
In-Reply-To: <49055@nixpkgs.nixlore.dev>
References: <49055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49055/commits/bddebbd20645bcbf5865471634c89cc017059714
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyarrow/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyarrow/default.nix b/pkgs/development/python-modules/pyarrow/default.nix
index f105a4939bc5..9b6fa8083509 100644
--- a/pkgs/development/python-modules/pyarrow/default.nix
+++ b/pkgs/development/python-modules/pyarrow/default.nix
@@ -49,12 +49,11 @@ buildPythonPackage rec {
     rm pyarrow/tests/deserialize_buffer.py
     substituteInPlace pyarrow/tests/test_feather.py --replace "test_deserialize_buffer_in_different_process" "_disabled"
 
-    # remove $out from PYTHON_PATH
-    sed -i '1iimport sys; print(sys.path.pop(0))' nix_run_setup
+    # remove pwd from PYTHONPATH
+    export PYTHONPATH=$(printf "$PYTHONPATH" | sed "s|$TMP||")
+echo $PYTHONPATH
   '';
 
-PYTHONVERBOSE=1;
-
   ARROW_HOME = _arrow-cpp;
   PARQUET_HOME = _parquet-cpp;
 
