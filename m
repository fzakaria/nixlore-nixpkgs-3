From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.empty-files: 0.0.9 -> 0.0.10
Date: Wed, 30 Dec 2026 19:11:55 +0000
Message-ID: <609536.patch.e50ae80da6a8@nixpkgs.nixlore.dev>
In-Reply-To: <609536@nixpkgs.nixlore.dev>
References: <609536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609536/commits/e50ae80da6a8bbe380f95b9d15c3e1c29b5cd94a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/empty-files/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/empty-files/default.nix b/pkgs/development/python-modules/empty-files/default.nix
index 0c8bdfcae17a..80cf62477db5 100644
--- a/pkgs/development/python-modules/empty-files/default.nix
+++ b/pkgs/development/python-modules/empty-files/default.nix
@@ -7,18 +7,18 @@
 
 buildPythonPackage rec {
   pname = "empty-files";
-  version = "0.0.9";
+  version = "0.0.10";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "approvals";
     repo = "EmptyFiles.Python";
     tag = "v${version}";
-    hash = "sha256-P/woyAN9cYdxryX1iM36C53c9dL6lo4eoTzBWT2cd3A=";
+    hash = "sha256-1cM88WSeEyMuKlQITphuInqlU7jr+P5guaQo+h8EStg=";
   };
 
   postPatch = ''
-    echo 'version_number = "v0.0.9"' > empty_files/version.py
+    echo 'version_number = "v0.0.10"' > empty_files/version.py
   '';
 
   propagatedBuildInputs = [ requests ];
