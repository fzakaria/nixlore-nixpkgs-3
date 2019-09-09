From: "Adam Washington" <adam.washington@stfc.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sasview: 4.2.0 -> 4.2.2
Date: Mon, 09 Sep 2019 12:46:16 +0000
Message-ID: <68356.patch.74079cbce977@nixpkgs.nixlore.dev>
In-Reply-To: <68356@nixpkgs.nixlore.dev>
References: <68356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68356/commits/74079cbce977c4e3e061a350e2cf85c3953e56ce
X-GitHub-Login: rprospero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/misc/sasview/default.nix        | 4 ++--
 pkgs/applications/science/misc/sasview/local_config.patch | 7 -------
 2 files changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/science/misc/sasview/default.nix b/pkgs/applications/science/misc/sasview/default.nix
index ed6fa3ae886b..90a82d779823 100644
--- a/pkgs/applications/science/misc/sasview/default.nix
+++ b/pkgs/applications/science/misc/sasview/default.nix
@@ -17,7 +17,7 @@ in
 
 python.pkgs.buildPythonApplication rec {
   pname = "sasview";
-  version = "4.2.0";
+  version = "4.2.2";
 
   checkInputs = with python.pkgs; [
     pytest
@@ -61,7 +61,7 @@ python.pkgs.buildPythonApplication rec {
     owner = "SasView";
     repo = "sasview";
     rev = "v${version}";
-    sha256 = "0k3486h46k6406h0vla8h68fd78wh3dcaq5w6f12jh6g4cjxv9qa";
+    sha256 = "0w0n02vswmhhbwqk1z6ahq5z46sa8bp20j3l6w82jqsj5d2f10xz";
   };
 
   patches = [ ./pyparsing-fix.patch ./local_config.patch ];
diff --git a/pkgs/applications/science/misc/sasview/local_config.patch b/pkgs/applications/science/misc/sasview/local_config.patch
index 5b6c3436494a..22d627b59725 100644
--- a/pkgs/applications/science/misc/sasview/local_config.patch
+++ b/pkgs/applications/science/misc/sasview/local_config.patch
@@ -13,10 +13,3 @@ index ece08fd4c..926768593 100644
  
  def make_custom_config_path(user_dir):
      """
-@@ -116,4 +116,4 @@ def load_custom_config(path):
- 
-     from sas.sasview import custom_config
-     logger.info("GuiManager custom_config defaults to sas.sasview.custom_config")
--    return custom_config
-\ No newline at end of file
-+    return custom_config
