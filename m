From: "JeffreyBenjaminBrown" <jeffbrown.the@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add a broken recipe for serialosc.
Date: Tue, 28 Jan 2020 05:25:42 +0000
Message-ID: <78659.patch.2bbd13181199@nixpkgs.nixlore.dev>
In-Reply-To: <78659@nixpkgs.nixlore.dev>
References: <78659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78659/commits/2bbd131811991bec9ae6b296b5cd1441640c306c
X-GitHub-Login: JeffreyBenjaminBrown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/serialosc/default.nix           | 54 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/libraries/serialosc/default.nix

diff --git a/pkgs/development/libraries/serialosc/default.nix b/pkgs/development/libraries/serialosc/default.nix
new file mode 100644
index 000000000000..d63289a9cf29
--- /dev/null
+++ b/pkgs/development/libraries/serialosc/default.nix
@@ -0,0 +1,54 @@
+# PITFALL: Depends on libmonome, which is available from this repo, or from
+# [my fork of nixpkgs](https://github.com/JeffreyBenjaminBrown/nixpkgs),
+# but which is not yet part of the nixpkgs master branch.
+
+{ stdenv, libmonome, liblo, fetchgit, python3, wafHook, libudev, udev, systemd, avahi-compat, avahi }:
+
+stdenv.mkDerivation rec {
+  name = "serialosc";
+  version = "v1.4.1";
+
+  src = fetchgit {
+    # Once, it seemed to finish, and I don't know how! Then it crashed with:
+    # Switched to a new branch 'fetchgit'
+    # removing `.git'...
+    # hash mismatch in fixed-output derivation '/nix/store/5zj802wfjd0ima92lpzzsqdjqvrnrwf9-serialosc':
+    # wanted: sha256:1vqcxi32wc4pklbddllflkaigkfvd4ykwrjqccayvrk10dx1sna3
+    # got:    sha256:1zmzjasv21ix7i7s58a31k0025ji32hv2jm2ww6s0xhjmr5ax34j
+
+    # This way it [[gets pretty far]].
+    # The fetchSubmodules value I set again seems to have no effect.
+    url = https://github.com/monome/serialosc.git;
+    rev = "v1.4.1";
+    sha256 = "1zmzjasv21ix7i7s58a31k0025ji32hv2jm2ww6s0xhjmr5ax34j";
+
+    # For this I duplicated the serialosc repo including all submodules.
+    # It seems to behave just like the [[gets pretty far]] config.
+    # url = https://github.com/JeffreyBenjaminBrown/serialosc-nix-cheat;
+    # sha256 = "1pm49yqimpard9x2qbma1gyxlmv5bk0kwppn5djnfklgp636km1n";
+
+    # This is currently the hash of master.
+    # Gives me "Submodules aren't initialized!"
+    # url = https://github.com/monome/serialosc.git;
+    # sha256 = "0hc8jpn4vbv52g9rnqprfjybbhvj6dzra5rkdyq9g6h4fqpqlrwm";
+
+    # If I use what prefetch gives me, it always fails, with
+    # "Submodules aren't initialized!"
+    # url = https://github.com/monome/serialosc.git;
+    # sha256 = "1vqcxi32wc4pklbddllflkaigkfvd4ykwrjqccayvrk10dx1sna3";
+    # I've tried fetchSubmodules = false, true, or omitted.
+  };
+
+  nativeBuildInputs = [ wafHook ];
+  buildInputs = [
+    avahi
+    avahi-compat
+    liblo
+    libmonome
+    libudev
+    libudev
+    python3
+    systemd
+    udev
+  ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e81710ded338..70c2f37fa35b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8905,6 +8905,8 @@ in
 
   serialdv = callPackage ../development/libraries/serialdv {  };
 
+  serialosc = callPackage ../development/libraries/serialosc { };
+
   serpent = callPackage ../development/compilers/serpent { };
 
   shmig = callPackage ../development/tools/database/shmig { };
