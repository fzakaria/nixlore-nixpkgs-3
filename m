From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pythonPackages.fuzzyfinder: init at 1.0.0
Date: Mon, 18 Sep 2017 09:12:27 +0000
Message-ID: <29524.patch.43ffe9f569f5@nixpkgs.nixlore.dev>
In-Reply-To: <29524@nixpkgs.nixlore.dev>
References: <29524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29524/commits/43ffe9f569f52737588203facbfc29e654655038
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bc55c414aa05..43c4815d043c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -558,6 +558,23 @@ in {
 
   funcsigs = callPackage ../development/python-modules/funcsigs { };
 
+  fuzzyfinder = buildPythonPackage rec {
+    name = "fuzzyfinder-${version}";
+    version = "1.0.0";
+
+    src = fetchurl {
+      url = "mirror://pypi/f/fuzzyfinder/${name}.tar.gz";
+      sha256 = "11w0kha42a9kya4rv6amrhdhh4m26kzxrvg43mm3c7wiz3i4h7k9";
+    };
+
+    buildInputs = with pythonPackages; [ simplejson ];
+
+    meta = with lib; {
+      homepage = https://github.com/amjith/fuzzyfinder;
+      license = licenses.BSD;
+    };
+  };
+
   APScheduler = callPackage ../development/python-modules/APScheduler { };
 
   args = callPackage ../development/python-modules/args { };
