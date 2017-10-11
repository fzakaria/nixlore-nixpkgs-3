From: "Teal Gaure" <~@Teal.Gr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] snapcast: init at 0.11.1
Date: Wed, 11 Oct 2017 18:03:31 +0000
Message-ID: <30323.patch.de7a51a3e25b@nixpkgs.nixlore.dev>
In-Reply-To: <30323@nixpkgs.nixlore.dev>
References: <30323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30323/commits/de7a51a3e25b3db8df378bf6cb09b9922f2030cb
X-GitHub-Login: TealG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/snapcast/client.nix | 34 +++++++++++++++++++++
 pkgs/applications/audio/snapcast/server.nix | 34 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  3 ++
 3 files changed, 71 insertions(+)
 create mode 100644 pkgs/applications/audio/snapcast/client.nix
 create mode 100644 pkgs/applications/audio/snapcast/server.nix

diff --git a/pkgs/applications/audio/snapcast/client.nix b/pkgs/applications/audio/snapcast/client.nix
new file mode 100644
index 000000000000..c90f214f5251
--- /dev/null
+++ b/pkgs/applications/audio/snapcast/client.nix
@@ -0,0 +1,34 @@
+{ stdenv, fetchFromGitHub, alsaLib, libvorbis, tremor, flac, alsaUtils, avahi }:
+
+stdenv.mkDerivation rec {
+  name = "snapcast-client-${version}";
+  version = "v0.11.1";
+
+  src = fetchFromGitHub {
+    owner = "badaix";
+    repo = "snapcast";
+    rev = version;
+    sha256 = "15bzc4didslk6lprb74cv0d2m9hdvxh4vaah3jrkazvnignqmwfh";
+    fetchSubmodules = true;
+  };
+
+  buildInputs = [ alsaLib alsaUtils libvorbis tremor flac avahi ];
+
+  buildPhase = ''
+    cd client
+    make DESTDIR=$out
+  '';
+
+  installPhase = ''
+    install -vD snapclient $out/bin/snapclient
+    install -vD snapclient.1 $out/share/man/man1/snapclient.1
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Synchronous multi-room audio player -- client";
+    homepage = https://github.com/badaix/snapcast;
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ TealG ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/applications/audio/snapcast/server.nix b/pkgs/applications/audio/snapcast/server.nix
new file mode 100644
index 000000000000..b87818f21b33
--- /dev/null
+++ b/pkgs/applications/audio/snapcast/server.nix
@@ -0,0 +1,34 @@
+{ stdenv, fetchFromGitHub, alsaLib, alsaUtils, libvorbis, flac, avahi }:
+
+stdenv.mkDerivation rec {
+  name = "snapcast-server-${version}";
+  version = "v0.11.1";
+
+  src = fetchFromGitHub {
+    owner = "badaix";
+    repo = "snapcast";
+    rev = version;
+    sha256 = "15bzc4didslk6lprb74cv0d2m9hdvxh4vaah3jrkazvnignqmwfh";
+    fetchSubmodules = true;
+  };
+
+  buildInputs = [ alsaLib alsaUtils libvorbis flac avahi ];
+
+  buildPhase = ''
+    cd server
+    make DESTDIR=$out
+  '';
+
+  installPhase = ''
+    install -vD snapserver $out/bin/snapserver
+    install -vD snapserver.1 $out/share/man/man1/snapserver.1
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Synchronous multi-room audio player -- server";
+    homepage = https://github.com/badaix/snapcast;
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ TealG ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8d87a483beef..be8ec842ace9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4415,6 +4415,9 @@ with pkgs;
 
   snabb = callPackage ../tools/networking/snabb { } ;
 
+  snapcast-client = callPackage ../applications/audio/snapcast/client.nix { };
+  snapcast-server = callPackage ../applications/audio/snapcast/server.nix { };
+
   sng = callPackage ../tools/graphics/sng {
     libpng = libpng12;
   };
