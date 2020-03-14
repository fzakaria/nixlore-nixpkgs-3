From: "S. Nordin Abouzahra" <abouzahra.9@wright.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] aucatctl: init at 0.1
Date: Sat, 14 Mar 2020 08:36:26 +0000
Message-ID: <82556.patch.792e534f88c7@nixpkgs.nixlore.dev>
In-Reply-To: <82556@nixpkgs.nixlore.dev>
References: <82556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82556/commits/792e534f88c7bf80be9f878a6f19a09cda45f485
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows those who use sndiod to adjust the volume of audio programs.
---
 pkgs/applications/audio/aucatctl/default.nix | 37 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/applications/audio/aucatctl/default.nix

diff --git a/pkgs/applications/audio/aucatctl/default.nix b/pkgs/applications/audio/aucatctl/default.nix
new file mode 100644
index 000000000000..1a4cab7c746b
--- /dev/null
+++ b/pkgs/applications/audio/aucatctl/default.nix
@@ -0,0 +1,37 @@
+{ stdenv, fetchurl, sndio, libbsd }:
+
+stdenv.mkDerivation rec {
+  pname = "aucatctl";
+  version = "0.1";
+  src = fetchurl {
+    url = "http://www.sndio.org/${pname}-${version}.tar.gz";
+    sha256 = "524f2fae47db785234f166551520d9605b9a27551ca438bd807e3509ce246cf0";
+  };
+
+  buildInputs = [ sndio ] ++ stdenv.lib.optionals stdenv.isLinux [ libbsd ];
+
+  outputs = [ "out" "man" ];
+
+  prePatch = stdenv.lib.optionalString stdenv.isLinux ''
+    # Required patching to build on Linux.
+    substituteInPlace Makefile \
+      --replace '-lsndio' '-lsndio -lbsd' \
+      --replace '/usr/local' '${placeholder "out"}'
+
+    # Fix warning about implicit declaration of function 'strlcpy'
+    substituteInPlace aucatctl.c \
+      --replace '#include <string.h>' '#include <bsd/string.h>'
+  '';
+
+  postInstall = ''
+    moveToOutput share/man $man
+  '';
+
+  meta = with stdenv.lib; {
+    description = "The aucatctl utility sends MIDI messages to control sndiod and/or aucat volumes";
+    homepage = http://www.sndio.org;
+    license = licenses.isc;
+    maintainers = with maintainers; [ sna ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a22bf3e92017..6f02d2c35c6c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18343,6 +18343,8 @@ in
 
   astroid = callPackage ../applications/networking/mailreaders/astroid { };
 
+  aucatctl = callPackage ../applications/audio/aucatctl { };
+
   audacious = callPackage ../applications/audio/audacious { };
   audaciousQt5 = libsForQt5.callPackage ../applications/audio/audacious/qt-5.nix { };
 
