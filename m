From: "Tobias Geerinckx-Rice" <tobias.geerinckx.rice@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add stress-ng 0.03.09: stress test a computer system
Date: Wed, 14 Jan 2015 09:02:49 +0000
Message-ID: <5763.patch.d885a5003a46@nixpkgs.nixlore.dev>
In-Reply-To: <5763@nixpkgs.nixlore.dev>
References: <5763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5763/commits/d885a5003a46f43415b23a1384268ddf6f2f594b
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/stress-ng/default.nix | 39 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/tools/system/stress-ng/default.nix

diff --git a/pkgs/tools/system/stress-ng/default.nix b/pkgs/tools/system/stress-ng/default.nix
new file mode 100644
index 000000000000..73dda1b55166
--- /dev/null
+++ b/pkgs/tools/system/stress-ng/default.nix
@@ -0,0 +1,39 @@
+{ stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  version = "0.03.09";
+  name = "stress-ng-${version}";
+
+  src = fetchurl {
+    url = "http://kernel.ubuntu.com/~cking/tarballs/stress-ng/${name}.tar.gz";
+    sha256 = "0lpm04yn7jkfbmdhv73vnnskj492cwvcddh962pgz1mb5rzdkskj";
+  };
+
+  patchPhase = ''
+    substituteInPlace Makefile --replace "/usr" ""
+  '';
+
+  enableParallelBuilding = true;
+
+  makeFlags = "DESTDIR=$(out)";
+
+  meta = with stdenv.lib; {
+    description = "Stress test a computer system";
+    longDescription = ''
+      Stress test a computer system in various selectable ways, by exercising
+      various physical subsystems of a computer as well as the various
+      operating system kernel interfaces. Stress-ng features:
+      - over 60 different stress tests
+      - over 50 CPU specific stress tests that exercise floating point,
+        integer, bit manipulation and control flow
+      - over 20 virtual memory stress tests
+      stress-ng was originally intended to make a machine work hard and trip
+      hardware issues such as thermal overruns as well as operating system
+      bugs that only occur when a system is being thrashed hard.
+    '';
+    homepage = http://kernel.ubuntu.com/~cking/stress-ng/;
+    license = with licenses; gpl2Plus;
+    platforms = with platforms; linux;
+    maintainers = with maintainers; [ nckx ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7fe6b9f53fe5..b53291a49f21 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2520,6 +2520,8 @@ let
 
   stress = callPackage ../tools/system/stress { };
 
+  stress-ng = callPackage ../tools/system/stress-ng { };
+
   storeBackup = callPackage ../tools/backup/store-backup { };
 
   stow = callPackage ../tools/misc/stow { };
