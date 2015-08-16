From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shake: init at 0.15.4
Date: Sun, 16 Aug 2015 19:22:38 +0000
Message-ID: <9283.patch.804461a452fb@nixpkgs.nixlore.dev>
In-Reply-To: <9283@nixpkgs.nixlore.dev>
References: <9283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9283/commits/804461a452fbe077a30e1135dc4b4c1c85a3365f
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/build-managers/shake/default.nix    | 27 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/tools/build-managers/shake/default.nix

diff --git a/pkgs/development/tools/build-managers/shake/default.nix b/pkgs/development/tools/build-managers/shake/default.nix
new file mode 100644
index 000000000000..45d73413d6cf
--- /dev/null
+++ b/pkgs/development/tools/build-managers/shake/default.nix
@@ -0,0 +1,27 @@
+{ mkDerivation, base, binary, bytestring, deepseq, directory, extra
+, filepath, hashable, js-flot, js-jquery, old-time, process
+, QuickCheck, random, stdenv, time, transformers, unix
+, unordered-containers, utf8-string
+, gcc
+}:
+mkDerivation {
+  pname = "shake";
+  version = "0.15.4";
+  sha256 = "189qyxvy6rxlkgmssy2v66f7anp4q9xjmwqcpwxq86h0pj7vr3i9";
+  isLibrary = true;
+  isExecutable = true;
+  buildDepends = [
+    base binary bytestring deepseq directory extra filepath hashable
+    js-flot js-jquery old-time process random time transformers unix
+    unordered-containers utf8-string
+  ];
+  testDepends = [
+    base binary bytestring deepseq directory extra filepath hashable
+    js-flot js-jquery old-time process QuickCheck random time
+    transformers unix unordered-containers utf8-string
+    gcc
+  ];
+  homepage = http://shakebuild.com;
+  description = "Build system library, like Make, but more accurate dependencies";
+  license = stdenv.lib.licenses.bsd3;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7889e5c334d8..28c8bcd6e6c8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14855,6 +14855,8 @@ let
 
   seafile-shared = callPackage ../misc/seafile-shared { };
 
+  shake = haskellPackages.callPackage ../development/tools/build-managers/shake { };
+
   slock = callPackage ../misc/screensavers/slock { };
 
   soundOfSorting = callPackage ../misc/sound-of-sorting { };
