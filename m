From: "Frank Doepper" <woffs@woffs.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] poezio-git: init at 0.11-44-gc88459c
Date: Fri, 15 Sep 2017 21:32:03 +0000
Message-ID: <29437.patch.516d8e2ed2b4@nixpkgs.nixlore.dev>
In-Reply-To: <29437@nixpkgs.nixlore.dev>
References: <29437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29437/commits/516d8e2ed2b4ed22684f3e6fecc5ac376625c07e
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix    |  1 +
 pkgs/top-level/python-packages.nix | 30 ++++++++++++++++++++++++++++++
 2 files changed, 31 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 61c35ca93b14..0c753a8e9f3b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15805,6 +15805,7 @@ with pkgs;
   pmenu = callPackage ../applications/misc/pmenu { };
 
   poezio = python3Packages.poezio;
+  poezio-git = python3Packages.poezio-git;
 
   pommed = callPackage ../os-specific/linux/pommed {};
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bc55c414aa05..981b4683df12 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -25773,6 +25773,36 @@ EOF
     };
   };
 
+  poezio-git = buildPythonApplication rec {
+    name = "poezio-${version}";
+    version = "0.11-44-gc88459c";
+    src = pkgs.fetchgit {
+      url = "git://git.poez.io/poezio/";
+      rev = "v${version}";
+      sha256 = "0zhf84c6mk3zf1xpx2kd89ax05k4ngw5v51w99jdfxllfg74k2xi";
+    };
+
+    disabled = pythonOlder "3.4";
+
+    buildInputs = with self; [ pytest ];
+    propagatedBuildInputs = with self ; [ aiodns slixmpp pyinotify potr mpd2 ];
+
+    patches = [
+      ../development/python-modules/poezio/fix_gnupg_import.patch
+    ];
+
+    checkPhase = ''
+      py.test
+    '';
+
+    meta = {
+      description = "Free console XMPP client";
+      homepage = http://poez.io;
+      license = licenses.mit;
+      maintainers = with maintainers; [ lsix woffs ];
+    };
+  };
+
   potr = buildPythonPackage rec {
     version = "1.0.1";
     name = "potr-${version}";
