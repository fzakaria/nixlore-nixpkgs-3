From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-calamine: 0.8.3 -> 0.11.0
Date: Tue, 20 Oct 2026 10:21:45 +0000
Message-ID: <576325.patch.0fd1fc40ed82@nixpkgs.nixlore.dev>
In-Reply-To: <576325@nixpkgs.nixlore.dev>
References: <576325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576325/commits/0fd1fc40ed82b463e9ec6083102a0ba117c2c499
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-calamine/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/python-calamine/default.nix b/pkgs/development/python-modules/python-calamine/default.nix
index ffadaa09d098..660c1bda781c 100644
--- a/pkgs/development/python-modules/python-calamine/default.nix
+++ b/pkgs/development/python-modules/python-calamine/default.nix
@@ -13,19 +13,19 @@
 
 buildPythonPackage rec {
   pname = "python-calamine";
-  version = "0.8.3";
+  version = "0.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dimastbk";
     repo = "python-calamine";
     tag = "v${version}";
-    hash = "sha256-7P75jGsBMfdC6AusyRTdOx0NA3kadReacLUm9tY551g=";
+    hash = "sha256-77eDu7B12y+cyPPSAp30jvSS4atEsNg6GBPY4SYyTNM=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-ESp1ig2IQqN3TOcAMQ1vHCeeJMuj3cYs0O+8w8NA/2k=";
+    hash = "sha256-ofak11cH19S7yT3IiJ1LMmm+VCSir/P5UfAgNhiNpjw=";
   };
 
   buildInputs = [ libiconv ];
