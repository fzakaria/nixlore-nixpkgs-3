From: "Patrick Mahoney" <pat@polycrystal.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gettext: add derivation for 0.19 series
Date: Sat, 10 Jan 2015 21:31:31 +0000
Message-ID: <5699.patch.70e7b3447046@nixpkgs.nixlore.dev>
In-Reply-To: <5699@nixpkgs.nixlore.dev>
References: <5699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5699/commits/70e7b3447046e8608623816c8c176beb52927f9a
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gettext/0.19.nix | 10 ++++++++++
 pkgs/top-level/all-packages.nix             |  1 +
 2 files changed, 11 insertions(+)
 create mode 100644 pkgs/development/libraries/gettext/0.19.nix

diff --git a/pkgs/development/libraries/gettext/0.19.nix b/pkgs/development/libraries/gettext/0.19.nix
new file mode 100644
index 000000000000..27a8bd252c8a
--- /dev/null
+++ b/pkgs/development/libraries/gettext/0.19.nix
@@ -0,0 +1,10 @@
+{ stdenv, fetchurl, gettext }:
+
+stdenv.lib.overrideDerivation gettext (attrs: rec {
+  name = "gettext-0.19.4";
+
+  src = fetchurl {
+    url = "mirror://gnu/gettext/${name}.tar.gz";
+    sha256 = "0gvz86m4cs8bdf3mwmwsyx6lrq4ydfxgadrgd9jlx32z3bnz3jca";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 908d64be5de7..df0dea75c529 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5320,6 +5320,7 @@ let
 
   gettext_0_17 = callPackage ../development/libraries/gettext/0.17.nix { };
   gettext_0_18 = callPackage ../development/libraries/gettext { };
+  gettext_0_19 = callPackage ../development/libraries/gettext/0.19.nix { };
 
   gd = callPackage ../development/libraries/gd { };
 
