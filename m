From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] wip
Date: Wed, 24 Oct 2018 17:26:16 +0000
Message-ID: <49055.patch.26db0d4c8f04@nixpkgs.nixlore.dev>
In-Reply-To: <49055@nixpkgs.nixlore.dev>
References: <49055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49055/commits/26db0d4c8f04a052a861cf11c8a814638b8889f4
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyarrow/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyarrow/default.nix b/pkgs/development/python-modules/pyarrow/default.nix
index 1b5f7a4a4e48..ded3f377c191 100644
--- a/pkgs/development/python-modules/pyarrow/default.nix
+++ b/pkgs/development/python-modules/pyarrow/default.nix
@@ -51,10 +51,15 @@ buildPythonPackage rec {
 
 set -x
 env
+pwd
 cat nix_run_setup
   '';
 
-#  preFixup = "set -x";
+  installCheckPhase = attrs.checkPhase or ''
+    runHook preCheck
+    ${python.interpreter} setup.py test
+    runHook postCheck
+  '';
 
   ARROW_HOME = _arrow-cpp;
   PARQUET_HOME = _parquet-cpp;
