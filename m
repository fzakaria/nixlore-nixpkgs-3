From: "Viktor Stanchev" <me@viktorstanchev.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.buildnotify: init at 0.3.5
Date: Sat, 12 Nov 2016 23:19:18 +0000
Message-ID: <20374.patch.be886059f5de@nixpkgs.nixlore.dev>
In-Reply-To: <20374@nixpkgs.nixlore.dev>
References: <20374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20374/commits/be886059f5de91b704aa0290ebc2fc34ccdc534c
X-GitHub-Login: vikstrous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                |  1 +
 pkgs/top-level/python-packages.nix | 23 +++++++++++++++++++++++
 2 files changed, 24 insertions(+)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 735fc427c3c7..025e1e5d89a3 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -454,6 +454,7 @@
   vbmithr = "Vincent Bernardoff <vb@luminar.eu.org>";
   vcunat = "Vladimír Čunát <vcunat@gmail.com>";
   veprbl = "Dmitry Kalinkin <veprbl@gmail.com>";
+  vikstrous = "Viktor Stanchev <me@viktorstanchev.com>";
   viric = "Lluís Batlle i Rossell <viric@viric.name>";
   vizanto = "Danny Wilson <danny@prime.vc>";
   vklquevs = "vklquevs <vklquevs@gmail.com>";
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 37243a3e7efb..41286f6ff6e6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2158,6 +2158,29 @@ in {
     };
   };
 
+  buildnotify = buildPythonPackage rec {
+    name = "BuildNotify-${version}";
+    version = "0.3.5";
+
+    disabled = !isPy27;
+    doCheck = false;
+
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/b/buildnotify/${name}.tar.gz";
+      sha256 = "0659i9k579b456f3mnnfq6mxp0zg90jwmsimks2wd4n0mknq1fny";
+    };
+
+    propagatedBuildInputs = with self; [ dateutil setuptools pytz pyqt4 ];
+
+    meta = {
+      description = "Cruise Control build monitor";
+      homepage = https://bitbucket.org/Anay/buildnotify/wiki/Home;
+      license = licenses.gpl3;
+      maintainers = with maintainers; [ vikstrous ];
+      platforms = platforms.unix;
+    };
+  };
+
   buttersink = buildPythonPackage rec {
     name = "buttersink-0.6.8";
 
