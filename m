From: "Nadrieril" <nadrieril@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pythonPackages.weboob: forgot a dependency
Date: Thu, 11 Jan 2018 22:36:38 +0000
Message-ID: <33757.patch.dce8bbd0884a@nixpkgs.nixlore.dev>
In-Reply-To: <33757@nixpkgs.nixlore.dev>
References: <33757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33757/commits/dce8bbd0884ae4c927d0efca28fa9e6bc80f85c4
X-GitHub-Login: Nadrieril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/weboob/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/weboob/default.nix b/pkgs/development/python-modules/weboob/default.nix
index b458a946d8b2..56aec3faa9df 100644
--- a/pkgs/development/python-modules/weboob/default.nix
+++ b/pkgs/development/python-modules/weboob/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = with pythonPackages; [ pillow prettytable pyyaml dateutil
     gdata requests mechanize feedparser lxml gnupg pyqt5 libyaml
     simplejson cssselect futures pdfminer termcolor google_api_python_client
-    html2text ];
+    html2text unidecode ];
 
   checkPhase = ''
     nosetests
