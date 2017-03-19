From: "neeasade" <nathanisom27@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] mpvc: init at unstable-2017-03-18
Date: Sun, 19 Mar 2017 01:17:15 +0000
Message-ID: <24037.patch.6028f8a70e3c@nixpkgs.nixlore.dev>
In-Reply-To: <24037@nixpkgs.nixlore.dev>
References: <24037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24037/commits/6028f8a70e3cb54a0c54df7a178aafa12fd71b7e
X-GitHub-Login: neeasade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/mpvc/default.nix | 37 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/applications/misc/mpvc/default.nix

diff --git a/pkgs/applications/misc/mpvc/default.nix b/pkgs/applications/misc/mpvc/default.nix
new file mode 100644
index 000000000000..b72d1adb4914
--- /dev/null
+++ b/pkgs/applications/misc/mpvc/default.nix
@@ -0,0 +1,37 @@
+{ stdenv, socat, fetchFromGitHub, makeWrapper }:
+
+stdenv.mkDerivation rec {
+  name = "mpvc-unstable-2017-03-18";
+
+  src = fetchFromGitHub {
+    owner = "wildefyr";
+    repo = "mpvc";
+    rev = "aea5c661455248cde7ac9ddba5f63cc790d26512";
+    sha256 = "0qiyvb3ck1wyd3izajwvlq4bwgsbq7x8ya3fgi5i0g2qr39a1qml";
+  };
+
+  installPhase = ''
+    make PREFIX=$out install
+  '';
+
+  # defaults to make install.
+  buildPhase = ''
+    make PREFIX=$out
+  '';
+
+  postInstall = ''
+    makeWrapper ${socat}/bin/socat $out/bin/socat \
+      --prefix PATH : "$out/bin"
+    wrapProgram $out/bin/mpvc
+  '';
+
+  buildInputs = [ socat makeWrapper ];
+  outputs = [ "out" ];
+
+  meta = {
+    description = "A mpc-like control interface for mpv";
+    homepage = https://github.com/wildefyr/mpvc;
+    license = stdenv.lib.licenses.mit;
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 648a232d010e..c5d1ac9ebd9e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18311,6 +18311,8 @@ with pkgs;
 
   mg = callPackage ../applications/editors/mg { };
 
+  mpvc = callPackage ../applications/misc/mpvc { };
+
   aucdtect = callPackage ../tools/audio/aucdtect { };
 
   togglesg-download = callPackage ../tools/misc/togglesg-download { };
