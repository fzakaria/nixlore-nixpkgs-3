From: "Philip Lykke Carlsen" <plcplc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tortoisehg: 3.4.2 -> 3.6 It builds and runs. Tested very superficially with an empty repository.
Date: Mon, 16 Nov 2015 20:56:35 +0000
Message-ID: <11070.patch.d69e1956d77c@nixpkgs.nixlore.dev>
In-Reply-To: <11070@nixpkgs.nixlore.dev>
References: <11070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11070/commits/d69e1956d77c23966cb191843ce4ac5122967ce6
X-GitHub-Login: plcplc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/tortoisehg/default.nix             | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/version-management/tortoisehg/default.nix b/pkgs/applications/version-management/tortoisehg/default.nix
index 0c5aec00405f..5e95b408bf7e 100644
--- a/pkgs/applications/version-management/tortoisehg/default.nix
+++ b/pkgs/applications/version-management/tortoisehg/default.nix
@@ -2,19 +2,19 @@
 
 pkgs.buildPythonPackage rec {
     name = "tortoisehg-${version}";
-    version = "3.4.2";
+    version = "3.6";
     namePrefix = "";
 
     src = pkgs.fetchurl {
       url = "https://bitbucket.org/tortoisehg/targz/downloads/${name}.tar.gz";
-      sha256 = "18a587c8fybfjxbcj8i2smypxy7vfzmmrzibs74n3zy6dlb949nj";
+      sha256 = "ec43d13f029bb23a12129d2a2c3b3b4daf3d8121cbb5c9c23e4872f7b0b75ad8";
     };
 
     pythonPath = [ pkgs.pyqt4 mercurial ]
        ++ (with pyPackages; [qscintilla iniparse]);
 
     propagatedBuildInputs = with pyPackages; [ qscintilla iniparse ];
-    
+
     doCheck = false;
 
     postUnpack = ''
@@ -33,4 +33,4 @@ pkgs.buildPythonPackage rec {
       platforms = lib.platforms.linux;
       maintainers = [ "abcz2.uprola@gmail.com" ];
     };
-}
\ No newline at end of file
+}
