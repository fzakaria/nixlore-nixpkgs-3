From: =?utf-8?q?Nixk=C3=B6nner?= <56412084+nixkoenner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] added package nordlicht
Date: Thu, 10 Oct 2019 23:08:46 +0000
Message-ID: <70944.patch.7afd6249f8f0@nixpkgs.nixlore.dev>
In-Reply-To: <70944@nixpkgs.nixlore.dev>
References: <70944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70944/commits/7afd6249f8f0b754c570495867b9af75bc9ac2b3
X-GitHub-Login: nixkoenner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/video/nordlicht/default.nix | 34 ++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/tools/video/nordlicht/default.nix

diff --git a/pkgs/tools/video/nordlicht/default.nix b/pkgs/tools/video/nordlicht/default.nix
new file mode 100644
index 000000000000..5ac582b24012
--- /dev/null
+++ b/pkgs/tools/video/nordlicht/default.nix
@@ -0,0 +1,34 @@
+{ stdenv, fetchFromGitHub, cmake, ffmpeg, popt, help2man }:
+    with cmake;
+    stdenv.mkDerivation rec {
+        name = "nordlicht-${version}";
+        version = "0.4.5-git.7ad3f008.4b1751bd";
+        license = "GNU GPL v2 or later";
+        description = "creates colorful barcodes from video files";
+        src = fetchFromGitHub {
+            owner  = "nordlicht";
+            repo   = "nordlicht";
+            rev    = "7ad3f008afe803037b332822028faed64b1751bd";
+            sha256 = "14657zfzvq0iki8sn6rq789bgjr7wvvid9y2clfy25bi0a1gvnix";
+        };
+        buildInputs = [ cmake ffmpeg popt help2man ];
+        configurePhase = ''
+            mkdir build && cd build && cmake ..
+            # why in the galaxy does cmake drop files to
+            # /var/lib/empty/local/ and /var/lib/empty/local/usr/lib64/ ?
+            # I don't know, but this seems to fix it:
+            for f in CMakeCache.txt cmake_install.cmake
+            do
+                for d in lib{64,32}
+                do
+                    substituteInPlace "$f" --replace "$d" lib
+                done
+                for d in /var/empty/local /usr/lib
+                do
+                    substituteInPlace "$f" --replace "$d" ""
+                done
+            done
+        '';
+        installFlags = [ "DESTDIR=$(out)" "CMAKE_INSTAL_PREFIX=$(out)" ];
+    }
+    
