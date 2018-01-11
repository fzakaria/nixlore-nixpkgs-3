From: "Nadrieril" <nadrieril@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pythonPackages.weboob: run tests
Date: Thu, 11 Jan 2018 22:36:36 +0000
Message-ID: <33757.patch.266253f721e9@nixpkgs.nixlore.dev>
In-Reply-To: <33757@nixpkgs.nixlore.dev>
References: <33757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33757/commits/266253f721e93e04642a75e1f199a14d6cfae598
X-GitHub-Login: Nadrieril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2d828510c5ec..61c4a4f9bc9f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20770,11 +20770,17 @@ EOF
 
     setupPyBuildFlags = ["--qt" "--xdg"];
 
+    buildInputs = with self; [ nose ];
+
     propagatedBuildInputs = with self; [ pillow prettytable pyyaml dateutil
       gdata requests mechanize feedparser lxml pkgs.gnupg pyqt5 pkgs.libyaml
       simplejson cssselect futures pdfminer termcolor google_api_python_client
       html2text ];
 
+    checkPhase = ''
+      nosetests
+    '';
+
     meta = {
       homepage = http://weboob.org;
       description = "Collection of applications and APIs to interact with websites without requiring the user to open a browser";
