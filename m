From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dvc-with-remotes: migrate override wrapper to by-name
Date: Sat, 19 Dec 2026 16:30:54 +0000
Message-ID: <604721.patch.3f694e9b19e1@nixpkgs.nixlore.dev>
In-Reply-To: <604721@nixpkgs.nixlore.dev>
References: <604721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604721/commits/3f694e9b19e13ea3f29953610b2d1fce36514e07
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dv/dvc-with-remotes/package.nix | 10 ++++++++++
 pkgs/top-level/all-packages.nix              |  7 -------
 2 files changed, 10 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/by-name/dv/dvc-with-remotes/package.nix

diff --git a/pkgs/by-name/dv/dvc-with-remotes/package.nix b/pkgs/by-name/dv/dvc-with-remotes/package.nix
new file mode 100644
index 000000000000..9b29066fc418
--- /dev/null
+++ b/pkgs/by-name/dv/dvc-with-remotes/package.nix
@@ -0,0 +1,10 @@
+{
+  dvc,
+}:
+
+dvc.override {
+  enableGoogle = true;
+  enableAWS = true;
+  enableAzure = true;
+  enableSSH = true;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 399c3cb87b32..aaf2bb8b8fa4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1435,13 +1435,6 @@ with pkgs;
 
   dvc = with python3.pkgs; toPythonApplication dvc;
 
-  dvc-with-remotes = dvc.override {
-    enableGoogle = true;
-    enableAWS = true;
-    enableAzure = true;
-    enableSSH = true;
-  };
-
   easycrypt = callPackage ../applications/science/logic/easycrypt {
     why3 = pkgs.why3.override {
       ideSupport = false;
