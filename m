From: "Emery Hemingway" <emery@vfemail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tox, venom: initial expressions
Date: Wed, 11 Jun 2014 15:04:43 +0000
Message-ID: <2902.patch.0bb6b21f0aa3@nixpkgs.nixlore.dev>
In-Reply-To: <2902@nixpkgs.nixlore.dev>
References: <2902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2902/commits/0bb6b21f0aa31c161d879355ba5f3302ff97ec30
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/venom/default.nix | 24 +++++++++++++++++
 pkgs/development/libraries/tox/default.nix    | 26 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +++
 3 files changed, 54 insertions(+)
 create mode 100644 pkgs/applications/networking/venom/default.nix
 create mode 100644 pkgs/development/libraries/tox/default.nix

diff --git a/pkgs/applications/networking/venom/default.nix b/pkgs/applications/networking/venom/default.nix
new file mode 100644
index 000000000000..3df8627be21e
--- /dev/null
+++ b/pkgs/applications/networking/venom/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchgit, cmake, vala, pkgconfig, gtk3, gnome3, sqlite, json_glib, tox, libsodium }:
+
+let
+  date = "20140605";
+  rev  = "91b1f357e4df25818a7a34c260f4dae55b966446";
+in
+stdenv.mkDerivation {
+  name = "venom-${date}-${stdenv.lib.strings.substring 0 7 rev}";
+
+  src = fetchgit {
+    url = git://github.com/naxuroqa/Venom.git;
+    inherit rev;
+    sha256 = "106m4iiykg4hjamxha6v8mjj8vi59gl3584nvlv6qab8fz6y86s2";
+  };
+
+  buildInputs = [ cmake vala pkgconfig gtk3 gnome3.libgee sqlite json_glib tox libsodium ];
+
+  meta = {
+    description = "Vala/Gtk+ graphical user interface for Tox";
+    license = stdenv.lib.licenses.gpl3;
+    homepage = https://github.com/naxuroqa/Venom;
+    maintainers = [ stdenv.lib.maintainers.emery ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/development/libraries/tox/default.nix b/pkgs/development/libraries/tox/default.nix
new file mode 100644
index 000000000000..b2515b961022
--- /dev/null
+++ b/pkgs/development/libraries/tox/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchgit, autoconf, automake, libtool, libsodium }:
+
+let
+  date = "20140611";
+  rev  = "63f25f86d38542c989898680ee091f7eb2306353";
+in
+stdenv.mkDerivation {
+  name = "tox-${date}-${stdenv.lib.strings.substring 0 7 rev}";
+
+  src = fetchgit {
+    url = git://github.com/irungentoo/ProjectTox-Core.git;
+    inherit rev;
+    sha256 = "0vk0x3yapssn6vvq12dbmz4b8b8v8xjqiyqf9lvr17wcgc28fm5d";
+  };
+
+  buildInputs = [ autoconf automake libtool libsodium ];
+
+  preConfigure = "./autogen.sh";
+
+  meta = {
+    description = "Secure messaging library";
+    license = stdenv.lib.licenses.gpl3;
+    homepage = http://tox.im;
+    maintainers = [ stdenv.lib.maintainers.emery ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c0cc88c208e0..67a40d689b3f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6114,6 +6114,8 @@ let
   tokyocabinet = callPackage ../development/libraries/tokyo-cabinet { };
   tokyotyrant = callPackage ../development/libraries/tokyo-tyrant { };
 
+  tox = callPackage ../development/libraries/tox { };
+
   tremor = callPackage ../development/libraries/tremor { };
 
   unicap = callPackage ../development/libraries/unicap {};
@@ -11165,6 +11167,8 @@ let
 
   patoline = PatolineEnv ocamlPackages_4_00_1;
 
+  venom = callPackage ../applications/networking/venom { };
+
   znc = callPackage ../applications/networking/znc { };
 
   zncModules = recurseIntoAttrs (
