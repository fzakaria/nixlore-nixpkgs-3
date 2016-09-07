From: "Rahul Gopinath" <rahul@gopinath.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mono: init at 4.6
Date: Wed, 07 Sep 2016 07:51:34 +0000
Message-ID: <18387.patch.359c5b652238@nixpkgs.nixlore.dev>
In-Reply-To: <18387@nixpkgs.nixlore.dev>
References: <18387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18387/commits/359c5b65223849d86896a24ac9308004bf56d6ce
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/mono/4.6.nix | 7 +++++++
 pkgs/top-level/all-packages.nix         | 5 +++++
 2 files changed, 12 insertions(+)
 create mode 100644 pkgs/development/compilers/mono/4.6.nix

diff --git a/pkgs/development/compilers/mono/4.6.nix b/pkgs/development/compilers/mono/4.6.nix
new file mode 100644
index 000000000000..03ccd776c600
--- /dev/null
+++ b/pkgs/development/compilers/mono/4.6.nix
@@ -0,0 +1,7 @@
+{ stdenv, callPackage, Foundation, libobjc }:
+
+callPackage ./generic.nix (rec {
+  inherit Foundation libobjc;
+  version = "4.6.0.182";
+  sha256 = "1sajwl7fqhkcmh697qqjj4z6amzkay7xf7npsvpm10gm071s5qi6";
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 86fa34a3b430..c285c7ccddc0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4991,6 +4991,11 @@ in
     inherit (darwin.apple_sdk.frameworks) Foundation;
   });
 
+  mono46 = lowPrio (callPackage ../development/compilers/mono/4.6.nix {
+    inherit (darwin) libobjc;
+    inherit (darwin.apple_sdk.frameworks) Foundation;
+  });
+
   monoDLLFixer = callPackage ../build-support/mono-dll-fixer { };
 
   mozart-binary = callPackage ../development/compilers/mozart/binary.nix { };
