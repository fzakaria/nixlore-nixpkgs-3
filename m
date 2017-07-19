From: "Elijah Caine" <elijahcainemv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] development/tools: Initial addition of ct package.
Date: Wed, 19 Jul 2017 05:10:29 +0000
Message-ID: <27486.patch.2888b0f12c76@nixpkgs.nixlore.dev>
In-Reply-To: <27486@nixpkgs.nixlore.dev>
References: <27486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27486/commits/2888b0f12c766541f05b9907922708f72ac82052
X-GitHub-Login: pop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ct/default.nix | 33 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/tools/ct/default.nix

diff --git a/pkgs/development/tools/ct/default.nix b/pkgs/development/tools/ct/default.nix
new file mode 100644
index 000000000000..278e83448a8a
--- /dev/null
+++ b/pkgs/development/tools/ct/default.nix
@@ -0,0 +1,33 @@
+{ stdenv, lib, fetchFromGitHub, buildGoPackage }:
+ 
+with lib;
+
+buildGoPackage rec {
+  name = "ct-${version}";
+  version = "0.4.1";
+
+  goPackagePath = "github.com/coreos/container-linux-config-transpiler";
+
+  outputs = [ "out" "bin" ];
+  outputBin = "bin";
+
+  src = fetchFromGitHub {
+    owner = "coreos";
+    repo = "container-linux-config-transpiler";
+    rev = "v${version}";
+    sha256="1017xkinja30jcam8p1x2d9q4vkgkfn7gvkad004jkbbmd2216sa";
+  };
+
+  buildFlagsArray = ''
+    -ldflags=-X ${goPackagePath}/internal/version.Raw=v${version}
+  '';
+
+  meta = {
+    description = "Convert a Container Linux Config into Ignition";
+    license = licenses.asl20;
+    homepage = https://github.com/coreos/container-linux-config-transpiler;
+    maintainers = with maintainers; [offline];
+    platforms = with platforms; unix;
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 83c92b639727..97ee61295962 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -535,6 +535,8 @@ with pkgs;
 
   bonnie = callPackage ../tools/filesystems/bonnie { };
 
+  ct = callPackage ../development/tools/ct { };
+
   djmount = callPackage ../tools/filesystems/djmount { };
 
   dgsh = callPackage ../shells/dgsh { };
