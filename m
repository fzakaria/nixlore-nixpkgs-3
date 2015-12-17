From: "Lancelot SIX" <lancelot@lancelotsix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.colorlog: init at 2.6.0
Date: Thu, 17 Dec 2015 18:32:42 +0000
Message-ID: <11795.patch.976a5f68fb9c@nixpkgs.nixlore.dev>
In-Reply-To: <11795@nixpkgs.nixlore.dev>
References: <11795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11795/commits/976a5f68fb9ce10036577b88440b1df3231ba1a6
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 135e5b06cb30..59ff6f9a9211 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1513,6 +1513,22 @@ in modules // {
     propagatedBuildInputs = with self; [ iowait psutil pyzmq tornado mock ];
   };
 
+  colorlog = buildPythonPackage rec {
+    name = "colorlog-${version}";
+    version = "2.6.0";
+
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/c/colorlog/${name}.tar.gz";
+      sha256 = "1s8z9zr4r18igr4rri71nba01arnpppifrkaxhi2xb51500sw0qg";
+    };
+
+    meta = {
+      description = "Log formatting with colors";
+      homepage = https://github.com/borntyping/python-colorlog;
+      license = licenses.free; # BSD-like
+    };
+  };
+
   colour = buildPythonPackage rec {
     name = "${pname}-${version}";
     pname = "colour";
