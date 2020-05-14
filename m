From: "Oleksii Filonenko" <brightone@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] jrnl: 1.9.8 -> 2.4.2
Date: Thu, 14 May 2020 07:47:32 +0000
Message-ID: <87793.patch.1f5c37c8b0e8@nixpkgs.nixlore.dev>
In-Reply-To: <87793@nixpkgs.nixlore.dev>
References: <87793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87793/commits/1f5c37c8b0e8dddc1ddc5ecc4e91bbf671f9271f
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/jrnl/default.nix | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/jrnl/default.nix b/pkgs/applications/misc/jrnl/default.nix
index 992b981c0037..a98a89098723 100644
--- a/pkgs/applications/misc/jrnl/default.nix
+++ b/pkgs/applications/misc/jrnl/default.nix
@@ -6,16 +6,27 @@ with python3.pkgs;
 
 buildPythonApplication rec {
   pname = "jrnl";
-  version = "1.9.8";
+  version = "2.4.2";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "d254c9c8f24dcf985b98a1d5311337c7f416e6305107eec34c567f58c95b06f4";
+    sha256 = "05m6h96mzw3fp6kyb49xipnv8vh8qmxg8mishfdjmx5zqwssc4qx";
   };
 
   propagatedBuildInputs = [
-    pytz six tzlocal keyring dateutil
-    parsedatetime pycrypto
+    ansiwrap
+    asteval
+    colorama
+    dateutil
+    keyring
+    parsedatetime
+    passlib
+    pycrypto
+    pytz
+    pyyaml
+    pyxdg
+    six
+    tzlocal
   ];
 
   # No tests in archive
