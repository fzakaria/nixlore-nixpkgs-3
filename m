From: "Joel Rivera" <rivera@joel.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] libthinkpad: init at 2.6
Date: Sun, 04 Nov 2018 09:52:36 +0000
Message-ID: <49734.patch.730e679ac78c@nixpkgs.nixlore.dev>
In-Reply-To: <49734@nixpkgs.nixlore.dev>
References: <49734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49734/commits/730e679ac78cac7e952804e945f32db1258f651a
X-GitHub-Login: cyraxjoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libthinkpad/default.nix         | 35 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/libraries/libthinkpad/default.nix

diff --git a/pkgs/development/libraries/libthinkpad/default.nix b/pkgs/development/libraries/libthinkpad/default.nix
new file mode 100644
index 000000000000..1f1ca98e04b2
--- /dev/null
+++ b/pkgs/development/libraries/libthinkpad/default.nix
@@ -0,0 +1,35 @@
+{ stdenv
+, fetchurl
+, cmake
+, systemd
+, libudev
+, acpid }:
+let
+  version = "2.6";
+in
+stdenv.mkDerivation {
+  name = "libthinkpad-${ version }";
+
+  src = fetchurl {
+    url = "https://github.com/libthinkpad/libthinkpad/archive/${ version }.tar.gz";
+    sha256 = "1yxaj063h68s3phka05fphpsnwp0iwgjnwdn8mg4a8chqc2zb5cq";
+  };
+
+  buildInputs = [ cmake systemd.dev libudev.dev acpid ];
+
+  meta = with stdenv.lib; {
+    description = "Library to change configuration and manage hardware events for ThinkPads";
+    homepage = https://github.com/libthinkpad/libthinkpad;
+    longDescription = ''
+      libthinkpad is a userspace general purpose library to change
+      hardware configuration and manage hardware events in the userspace
+      for Lenovo/IBM ThinkPad laptops.
+
+      The library unifies ACPI dispatchers, hardware information systems
+      and hardware configuration interfaces into a single userspace library.
+    '';
+    license = [ licenses.bsd2 ];
+    maintainers = with maintainers; [ cyraxjoe ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6bdb2be44800..21c1be1e0efc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1459,6 +1459,8 @@ with pkgs;
 
   libndtypes = callPackage ../development/libraries/libndtypes { };
 
+  libthinkpad = callPackage ../development/libraries/libthinkpad { };
+
   libxnd = callPackage ../development/libraries/libxnd { };
 
   link-grammar = callPackage ../tools/text/link-grammar { };
