From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] wip
Date: Wed, 24 Oct 2018 17:26:22 +0000
Message-ID: <49055.patch.ffda5aee5ab3@nixpkgs.nixlore.dev>
In-Reply-To: <49055@nixpkgs.nixlore.dev>
References: <49055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49055/commits/ffda5aee5ab33ddbae612f986f3a91e052c0770b
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyarrow/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyarrow/default.nix b/pkgs/development/python-modules/pyarrow/default.nix
index 48bd7660d06d..60bf3152b149 100644
--- a/pkgs/development/python-modules/pyarrow/default.nix
+++ b/pkgs/development/python-modules/pyarrow/default.nix
@@ -50,7 +50,7 @@ buildPythonPackage rec {
     substituteInPlace pyarrow/tests/test_feather.py --replace "test_deserialize_buffer_in_different_process" "_disabled"
 
     # remove $out from PYTHON_PATH
-    sed -i '1iimport sys; sys.path.pop(0)' nix_run_setup
+    sed -i '1iimport sys; print(sys.path.pop(0))' nix_run_setup
   '';
 
   ARROW_HOME = _arrow-cpp;
