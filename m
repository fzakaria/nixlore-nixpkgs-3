From: "Pascal Bach" <pascal.bach@nextrem.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] runv: initial at 1.0.0
Date: Sat, 23 Sep 2017 19:38:40 +0000
Message-ID: <29713.patch.eade4a88d1b8@nixpkgs.nixlore.dev>
In-Reply-To: <29713@nixpkgs.nixlore.dev>
References: <29713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29713/commits/eade4a88d1b8579cca3096e714000753f13423e4
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/runv/default.nix           | 36 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/applications/virtualization/runv/default.nix

diff --git a/pkgs/applications/virtualization/runv/default.nix b/pkgs/applications/virtualization/runv/default.nix
new file mode 100644
index 000000000000..be9589291bb2
--- /dev/null
+++ b/pkgs/applications/virtualization/runv/default.nix
@@ -0,0 +1,36 @@
+{ stdenv, lib, fetchFromGitHub, buildGoPackage, libvirt }:
+
+with lib;
+
+buildGoPackage rec {
+  name = "runv-${version}";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "hyperhq";
+    repo = "runv";
+    rev = "v${version}";
+    sha256 = "0dw1li834jjda8hqry9jvpks5703ss0m930sqpvqlzwx4adwwghp";
+  };
+
+  buildInputs = [ libvirt ];
+
+  goPackagePath = "github.com/hyperhq/runv";
+
+  buildPhase = ''
+    go install -p $NIX_BUILD_CORES -tags "static_build with_libvirt" -v $goPackagePath/cli
+  '';
+
+  # The binary is called cli because of the package name, so rename it to runv
+  postInstall = ''
+    mv $bin/bin/cli $bin/bin/runv
+  '';
+
+  meta = {
+    homepage = https://github.com/hyperhq/runv;
+    description = "Hypervisor-based Runtime for OCI";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ bachp ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c945bbe40609..56ede40d44ff 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16182,6 +16182,7 @@ with pkgs;
   rubyripper = callPackage ../applications/audio/rubyripper {};
 
   runc = callPackage ../applications/virtualization/runc {};
+  runv = callPackage ../applications/virtualization/runv {};
 
   rxvt = callPackage ../applications/misc/rxvt { };
 
