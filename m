From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python recommonmark: init at 0.2.0
Date: Thu, 26 Nov 2015 19:08:06 +0000
Message-ID: <11289.patch.ae866d8dc104@nixpkgs.nixlore.dev>
In-Reply-To: <11289@nixpkgs.nixlore.dev>
References: <11289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11289/commits/ae866d8dc104e1b03bc3e3c4f3703f93a503a2d4
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 79ddaebf6218..185a66b5d14e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15442,6 +15442,27 @@ let
     };
   };
 
+  recommonmark = buildPythonPackage rec {
+    name = "recommonmark-${version}";
+    version = "0.2.0";
+
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/r/recommonmark/${name}.tar.gz";
+      sha256 = "28c0babc79c487280fc5bf5daf1f3f1d734e9e4293ba929a7617524ff6911fd7";
+    };
+
+    buildInputs = with self; [ pytest sphinx ];
+    propagatedBuildInputs = with self; [ CommonMark docutils ];
+
+    meta = {
+      description = "A docutils-compatibility bridge to CommonMark";
+      homepage = https://github.com/rtfd/recommonmark;
+      license = licenses.mit;
+      maintainer = with maintainers; [ fridh ];
+    };
+
+  };
+
   redis = buildPythonPackage rec {
     name = "redis-2.10.3";
 
