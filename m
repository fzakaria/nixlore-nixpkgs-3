From: "Samuel Rivas" <samuelrivas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mixpanel: init at 4.0.2
Date: Tue, 17 Nov 2015 21:28:07 +0000
Message-ID: <11103.patch.f1f7a438d1bd@nixpkgs.nixlore.dev>
In-Reply-To: <11103@nixpkgs.nixlore.dev>
References: <11103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11103/commits/f1f7a438d1bd489972e281f419d477c98f68eb0f
X-GitHub-Login: samuelrivas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bbb4d6d87af2..b3d14de95f06 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2796,6 +2796,28 @@ let
     };
   };
 
+  mixpanel = buildPythonPackage rec {
+    version = "4.0.2";
+    name = "mixpanel-${version}";
+
+    src = pkgs.fetchzip {
+      url = "https://github.com/mixpanel/mixpanel-python/archive/${version}.zip";
+      sha256 = "0yq1bcsjzsz7yz4rp69izsdn47rvkld4wki2xmapp8gg2s9i8709";
+    };
+
+    buildInputs = with self; [ pytest mock ];
+    propagatedBuildInputs = with self; [ six ];
+    checkPhase = "py.test tests.py";
+
+    meta = {
+      homepage = https://github.com/mixpanel/mixpanel-python;
+      description = "This is the official Mixpanel Python library. This library
+                     allows for server-side integration of Mixpanel.";
+      license = stdenv.lib.licenses.asl20;
+    };
+  };
+
+
   pkginfo = buildPythonPackage rec {
     version = "1.2.1";
     name = "pkginfo-${version}";
