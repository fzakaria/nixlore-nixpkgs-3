From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] pythonPackages.google_appengine: init at 1.5.1 with webob at 0.9
Date: Fri, 27 May 2016 13:08:14 +0000
Message-ID: <15753.patch.2dffa5a6ff47@nixpkgs.nixlore.dev>
In-Reply-To: <15753@nixpkgs.nixlore.dev>
References: <15753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15753/commits/2dffa5a6ff470263071e27775a65fd20b6218818
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 40 ++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c695782838ae..809c87d37979 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10491,6 +10491,46 @@ in modules // {
     };
   };
 
+  google_appengine =
+  let
+      webob = buildPythonPackage rec {
+        version = "0.9";
+        name = "webob-${version}";
+
+        src = pkgs.fetchurl {
+          url = "mirror://pypi/W/WebOb/WebOb-${version}.tar.gz";
+          sha256 = "0ihwv8qk8sj2awwwj8i75ngzwfi1vgcrbmz5vkyjxsfjalnjqqgv";
+        };
+
+        propagatedBuildInputs = with self; [ nose ];
+
+        meta = {
+          description = "WSGI request and response object";
+          homepage = http://pythonpaste.org/webob/;
+          platforms = platforms.all;
+        };
+      };
+  in
+  buildPythonPackage rec {
+    name = "google-appengine-1.5.1";
+
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/g/google-appengine/${name}.tar.gz";
+      sha256 = "000bpjzjidfcrkyzxy50mcga6nhm9zjavqk7vcv6n0q01rfj1s6l";
+    };
+
+    buildInputs = with self; [ pyyaml ipaddr webob antlr3 ];
+
+    preConfigure = ''
+      sed -i '/ez_setup/d' setup.py
+    '';
+
+    meta = {
+      description = "Google AppEngine (unofficial easy-installable version of AppEngine SDK)";
+      homepage = https://github.com/worrp/gae-sdk;
+    };
+  };
+
   google_apputils = buildPythonPackage rec {
     name = "google-apputils-0.4.1";
     disabled = isPy3k;
