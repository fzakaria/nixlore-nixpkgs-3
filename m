From: "JeffreyBenjaminBrown" <jeffbrown.the@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Adds the libmonome package, as described here: https://github.com/monome/libmonome https://monome.org/docs/serialosc/linux/ It lets you control a monome, as described here: https://monome.org/
Date: Tue, 28 Jan 2020 05:25:41 +0000
Message-ID: <78659.patch.789140d27ec7@nixpkgs.nixlore.dev>
In-Reply-To: <78659@nixpkgs.nixlore.dev>
References: <78659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78659/commits/789140d27ec72d4543af18048fc4d249ac80d65c
X-GitHub-Login: JeffreyBenjaminBrown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libmonome/default.nix           | 48 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/libraries/libmonome/default.nix

diff --git a/pkgs/development/libraries/libmonome/default.nix b/pkgs/development/libraries/libmonome/default.nix
new file mode 100644
index 000000000000..1bea1c372822
--- /dev/null
+++ b/pkgs/development/libraries/libmonome/default.nix
@@ -0,0 +1,48 @@
+# PITFALL: If you'd prefer not to run this with `sudo` (which is sensible),
+# you'll need to make sure the user has access to the monome.
+# When the user does not, running `monomeserial`
+# will result in something like:
+#   [jeff@jbb-dell:~]$ monomeserial
+#   libmonome: could not open monome device: Permission denied
+#   failed to open /dev/ttyUSB0
+# In that case, run `ls -l <device path>`
+# (e.g., for the example above, `ls -l /dev/ttyUSB0`)
+# to find the name of the group that owns the device,
+# and add it to the user's `extraGroups` in the appropriate `.nix` file.
+
+# MAYBE A PROBLEM, but I'm guessing not:
+# The [installation instructions at monome.org](https://monome.org/docs/serialosc/raspbian/)
+# indicate that you should use `liblo-dev`, which is a Debian package.
+# This package instead depends on `liblo`.
+# When I view the Debian package:
+#   https://packages.debian.org/jessie/liblo-dev
+# it looks like all it contains is liblo 0.28-3:
+#   dep: liblo7 (= 0.28-3)
+# "liblo" in nixpkgs (currently) installs liblo 0.29:
+#   https://nixos.org/nixos/packages.html?channel=nixos-19.03&query=liblo
+
+# I found no wafHook documentation,
+# so I aped this file from the nixpkgs repo:
+# pkgs/tools/networking/weighttp/default.nix
+
+
+{ stdenv, libudev, liblo, fetchgit, python3, wafHook}:
+
+stdenv.mkDerivation rec {
+  name = "libmonome";
+  version = "v1.4.2";
+
+  src = fetchgit {
+    url = https://github.com/monome/libmonome.git;
+    rev = version;
+    # date = 2018-04-30T17:26:39-04:00;
+    sha256 = "17g4m17ibpcwyxzh4pqpd7h7xk146ay130jlk3zjjn23fypwahhi";
+  };
+
+  nativeBuildInputs = [ wafHook ];
+  buildInputs = [
+    liblo
+    libudev
+    python3
+  ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aedba5c21b7b..e81710ded338 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12558,6 +12558,8 @@ in
 
   liblo = callPackage ../development/libraries/liblo { };
 
+  libmonome = callPackage ../development/libraries/libmonome { };
+
   liblscp = callPackage ../development/libraries/liblscp { };
 
   libe-book = callPackage ../development/libraries/libe-book {};
