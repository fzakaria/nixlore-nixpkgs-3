From: =?utf-8?q?Milan_P=C3=A4ssler?= <me@pbb.lc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ectool: init at 4.10
Date: Sun, 11 Aug 2019 21:54:26 +0000
Message-ID: <66494.patch.25923639dbcb@nixpkgs.nixlore.dev>
In-Reply-To: <66494@nixpkgs.nixlore.dev>
References: <66494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66494/commits/25923639dbcbfb3efbdbe3c99985f556b79f38fa
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ectool/default.nix | 28 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix    |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/tools/misc/ectool/default.nix

diff --git a/pkgs/tools/misc/ectool/default.nix b/pkgs/tools/misc/ectool/default.nix
new file mode 100644
index 000000000000..0a2e78f1ca8d
--- /dev/null
+++ b/pkgs/tools/misc/ectool/default.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  pname = "ectool";
+  version = "4.10";
+
+  src = fetchurl {
+    url = "https://coreboot.org/releases/coreboot-${version}.tar.xz";
+    sha256 = "1jsiz17afi2lqg1jv6lsl8s05w7vr7iwgg86y2qp369hcz6kcwfa";
+  };
+
+  buildPhase = ''
+    make -C util/ectool
+  '';
+
+  installPhase = ''
+    install -Dm755 util/ectool/ectool $out/bin/ectool
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Dump the RAM of a laptop's Embedded/Environmental Controller (EC)";
+    homepage = "https://www.coreboot.org";
+    license = licenses.gpl2;
+    maintainers = [ maintainers.petabyteboy ];
+    platforms = [ "i686-linux" "x86_64-linux" ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4d0a21b95e46..5714ae1209d5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14979,6 +14979,8 @@ in
 
   ifdtool = callPackage ../tools/misc/ifdtool { };
 
+  ectool = callPackage ../tools/misc/ectool { };
+
   cbmem = callPackage ../tools/misc/cbmem { };
 
   nvramtool = callPackage ../tools/misc/nvramtool { };
