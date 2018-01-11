From: "Nadrieril" <nadrieril@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pythonPackages.weboob: 1.1 -> 1.3
Date: Thu, 11 Jan 2018 22:36:35 +0000
Message-ID: <33757.patch.518985e77e59@nixpkgs.nixlore.dev>
In-Reply-To: <33757@nixpkgs.nixlore.dev>
References: <33757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33757/commits/518985e77e592eb91aa6050bf36c9498c5357620
X-GitHub-Login: Nadrieril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 47563ac163b3..2d828510c5ec 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20760,17 +20760,20 @@ EOF
   };
 
   weboob = buildPythonPackage rec {
-    name = "weboob-1.1";
+    name = "weboob-1.3";
     disabled = ! isPy27;
 
     src = pkgs.fetchurl {
-      url = "https://symlink.me/attachments/download/324/${name}.tar.gz";
-      sha256 = "0736c5wsck2abxlwvx8i4496kafk9xchkkzhg4dcfbj0isldih6b";
+      url = "https://symlink.me/attachments/download/356/weboob-1.3.tar.gz";
+      sha256 = "0m5yh49lplvb57dfilczh65ky35fshp3g7ni31pwfxwqi1f7i4f9";
     };
 
     setupPyBuildFlags = ["--qt" "--xdg"];
 
-    propagatedBuildInputs = with self; [ pillow prettytable pyyaml dateutil gdata requests mechanize feedparser lxml pkgs.gnupg pyqt4 pkgs.libyaml simplejson cssselect futures pdfminer termcolor ];
+    propagatedBuildInputs = with self; [ pillow prettytable pyyaml dateutil
+      gdata requests mechanize feedparser lxml pkgs.gnupg pyqt5 pkgs.libyaml
+      simplejson cssselect futures pdfminer termcolor google_api_python_client
+      html2text ];
 
     meta = {
       homepage = http://weboob.org;
