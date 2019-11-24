From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rc-effect-playground: init at unstable-28-10-2019
Date: Sun, 24 Nov 2019 13:51:25 +0000
Message-ID: <74038.patch.27f9227fadb3@nixpkgs.nixlore.dev>
In-Reply-To: <74038@nixpkgs.nixlore.dev>
References: <74038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74038/commits/27f9227fadb3730ca4eb9d90fedc02ed78852ef4
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/rc-effect-playground/default.nix    | 36 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/applications/audio/rc-effect-playground/default.nix

diff --git a/pkgs/applications/audio/rc-effect-playground/default.nix b/pkgs/applications/audio/rc-effect-playground/default.nix
new file mode 100644
index 000000000000..8223d6ebfc0f
--- /dev/null
+++ b/pkgs/applications/audio/rc-effect-playground/default.nix
@@ -0,0 +1,36 @@
+{ stdenv, fetchFromGitHub, boost, cairo, lv2, pkgconfig }:
+
+stdenv.mkDerivation rec {
+  pname = "rc-effect-playground";
+  version = "unstable-28-10-2019";
+
+  src = fetchFromGitHub {
+    owner = "jpcima";
+    repo = pname;
+    rev = "7a0306bf0d426318195bccdd4290b7ccd284093d";
+    sha256 = "14nq9p3n4lnmpdvwdr7zhsfqc1v7dyrygnzcf83hvra1z515pwrm";
+    fetchSubmodules = true;
+  };
+
+  postPatch = ''
+    patchShebangs ./dpf/utils/generate-ttl.sh
+  '';
+
+  nativeBuildInputs = [ pkgconfig ];
+
+  buildInputs = [
+    boost cairo lv2
+  ];
+
+  makeFlags = [
+    "PREFIX=$(out)"
+  ];
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/jpcima/rc-effect-playground;
+    description = "Juno audio effect based on DISTRHO Plugin Framework";
+    maintainers = [ maintainers.magnetophon ];
+    platforms = platforms.linux;
+    license = licenses.isc;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a738cd4bf418..2b73b35eee8d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5934,6 +5934,8 @@ in
 
   rc = callPackage ../shells/rc { };
 
+  rc-effect-playground = callPackage ../applications/audio/rc-effect-playground { };
+
   rdma-core = callPackage ../os-specific/linux/rdma-core { };
 
   react-native-debugger = callPackage ../development/tools/react-native-debugger { };
