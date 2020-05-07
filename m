From: "Owen Lynch" <root@owenlynch.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] write: init at 209
Date: Thu, 07 May 2020 15:05:21 +0000
Message-ID: <87196.patch.92a7245428a3@nixpkgs.nixlore.dev>
In-Reply-To: <87196@nixpkgs.nixlore.dev>
References: <87196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87196/commits/92a7245428a3068819e97d1dad174231d5153fcb
X-GitHub-Login: olynch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/write/default.nix | 35 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/applications/editors/write/default.nix

diff --git a/pkgs/applications/editors/write/default.nix b/pkgs/applications/editors/write/default.nix
new file mode 100644
index 000000000000..186c700edcfc
--- /dev/null
+++ b/pkgs/applications/editors/write/default.nix
@@ -0,0 +1,35 @@
+{ stdenv
+, fetchurl
+, autoPatchelfHook
+, wrapQtAppsHook
+}:
+
+stdenv.mkDerivation rec {
+  version = "209";
+  pname = "write-${version}";
+
+  src = fetchurl {
+    url = "www.styluslabs.com/write/write209.tar.gz";
+    sha256 = "1p6glp4vdpwl8hmhypayc4cvs3j9jfmjfhhrgqm2xkgl5bfbv2qd";
+  };
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp Write $out/bin/
+  '';
+
+  nativeBuildInputs = [
+    wrapQtAppsHook
+    autoPatchelfHook
+  ];
+
+  meta = with stdenv.lib; {
+    homepage = "www.styluslabs.com";
+    description = "Write is a word processor for handwriting";
+    license = licenses.unfree;
+    maintainers = with maintainers; [
+      olynch
+    ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 23cb5d01d670..c8eff3191e55 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22701,6 +22701,8 @@ in
       );
   };
 
+  write = qt5.callPackage ../applications/editors/write { };
+
   wsjtx = qt5.callPackage ../applications/radio/wsjtx { };
 
   wxhexeditor = callPackage ../applications/editors/wxhexeditor {
