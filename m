From: "Nadrieril" <nadrieril@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] tokenserver: 1.2.11 -> 1.2.27
Date: Thu, 19 Oct 2017 22:20:17 +0000
Message-ID: <30594.patch.2c6ac939f8aa@nixpkgs.nixlore.dev>
In-Reply-To: <30594@nixpkgs.nixlore.dev>
References: <30594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30594/commits/2c6ac939f8aa24675f1930e25536463f10af1145
X-GitHub-Login: Nadrieril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7059f1749c2c..93a44976b4fa 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21240,17 +21240,18 @@ EOF
 
   tokenserver = buildPythonPackage rec {
     name = "tokenserver-${version}";
-    version = "1.2.11";
+    version = "1.2.27";
 
     src = pkgs.fetchgit {
       url = https://github.com/mozilla-services/tokenserver.git;
       rev = "refs/tags/${version}";
-      sha256 = "1cvkvxcday1qc3zyarasj3l7322w8afhrcxcsvb5wac1ryh1w6y2";
+      sha256 = "0il3bgjld495g9gxvvrm56kpan5swaizzg216qz3zxmb6w9ly3fm";
     };
 
     doCheck = false;
     buildInputs = [ self.testfixtures ];
-    propagatedBuildInputs = with self; [ cornice mozsvc pybrowserid tokenlib ];
+    propagatedBuildInputs = with self; [ cornice mozsvc pybrowserid tokenlib
+      pymysql umemcache hawkauthlib alembic pymysqlsa paste boto ];
 
     meta = {
       platforms = platforms.all;
