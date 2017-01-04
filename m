From: "Peter Marheine" <peter@taricorp.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/21] httpbin: 0.2.0 -> 0.5.0
Date: Wed, 04 Jan 2017 08:02:28 +0000
Message-ID: <21636.patch.46bf42b44728@nixpkgs.nixlore.dev>
In-Reply-To: <21636@nixpkgs.nixlore.dev>
References: <21636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21636/commits/46bf42b44728157e79ad2f8d7ca57ad9048af2ab
X-GitHub-Login: tari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e0f415010bb5..5788be21cc3a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12796,11 +12796,13 @@ in {
   });
 
   httpbin = buildPythonPackage rec {
-    name = "httpbin-0.2.0";
+    name = "httpbin-0.5.0";
+    # Fails to install on py3k
+    disabled = isPy3k;
 
     src = pkgs.fetchurl {
       url = "mirror://pypi/h/httpbin/${name}.tar.gz";
-      sha256 = "6b57f563900ecfe126015223a259463848daafbdc2687442317c0992773b9054";
+      sha256 = "79fbc5d27e4194ea908b0fa18e09a59d95d287c91667aa69bcd010342d1589b5";
     };
 
     propagatedBuildInputs = with self; [ flask markupsafe decorator itsdangerous six ];
