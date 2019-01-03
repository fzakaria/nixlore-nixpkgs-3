From: "gnidorah" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dro2midi: init at 1.6
Date: Thu, 03 Jan 2019 19:17:55 +0000
Message-ID: <53342.patch.298c3f14a28a@nixpkgs.nixlore.dev>
In-Reply-To: <53342@nixpkgs.nixlore.dev>
References: <53342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53342/commits/298c3f14a28aae4c503bc67545b2507198c747d8
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/dro2midi/default.nix | 42 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/tools/audio/dro2midi/default.nix

diff --git a/pkgs/tools/audio/dro2midi/default.nix b/pkgs/tools/audio/dro2midi/default.nix
new file mode 100644
index 000000000000..6b0a8707693d
--- /dev/null
+++ b/pkgs/tools/audio/dro2midi/default.nix
@@ -0,0 +1,42 @@
+{ stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  name = "dro2midi";
+  version = "1.6";
+
+  src = fetchFromGitHub {
+    repo = name;
+    owner = "Malvineous";
+    rev = "v${version}";
+    sha256 = "0yxr6rhyrlxv18175ipbr4z4fr90djm7ily9m607fmjgfwn5ldl6";
+  };
+
+  doCheck = true;
+
+  buildPhase = ''
+    ./make
+  '';
+
+  checkPhase = ''
+    substituteInPlace verify.sh \
+      --replace /tmp . \
+      --replace "wine ./dro2midi.exe" ./dro2midi \
+      --replace exit "exit 1"
+
+    ./verify.sh
+  '';
+
+  installPhase = ''
+    install -Dm755 dro2midi $out/bin/dro2midi
+    mkdir -p $out/share/dro2midi
+    install -Dm644 *.txt $out/share/dro2midi
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = http://www.shikadi.net/utils/dro2midi;
+    description = "Convert DRO files into MIDI and SBI instrument files";
+    license = "non-commercial";
+    maintainers = with maintainers; [ gnidorah ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2bcb2803c0eb..c830c1723aa9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1331,6 +1331,8 @@ in
     gtk = gtk3;
   };
 
+  dro2midi = callPackage ../tools/audio/dro2midi { };
+
   dtools = callPackage ../development/tools/dtools { };
 
   dtrx = callPackage ../tools/compression/dtrx { };
