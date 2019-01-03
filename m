From: "gnidorah" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dro2imf: init at 1.2
Date: Thu, 03 Jan 2019 19:17:56 +0000
Message-ID: <53342.patch.2dfab2941482@nixpkgs.nixlore.dev>
In-Reply-To: <53342@nixpkgs.nixlore.dev>
References: <53342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53342/commits/2dfab2941482051f509ee250f3023b6aa51e2c10
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/dro2imf/default.nix | 26 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/tools/audio/dro2imf/default.nix

diff --git a/pkgs/tools/audio/dro2imf/default.nix b/pkgs/tools/audio/dro2imf/default.nix
new file mode 100644
index 000000000000..0eb313233707
--- /dev/null
+++ b/pkgs/tools/audio/dro2imf/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  name = "dro2imf";
+  version = "1.2";
+
+  src = fetchFromGitHub {
+    repo = name;
+    owner = "Malvineous";
+    rev = "2ff00b3b988784b27b8991a459b7488f94733fa2";
+    sha256 = "18vp5yn76fafjqpi6rp7adygy5s8g5526nwpzz14gxmpzk4s5k8h";
+  };
+
+  installPhase = ''
+    install -Dm755 dro2imf $out/bin/dro2imf
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = http://www.shikadi.net/utils/dro2imf;
+    description = "Convert DOSBox OPL captures (.dro) into id Software .imf format ";
+    license = licenses.free;
+    maintainers = with maintainers; [ gnidorah ];
+    platforms = platforms.linux;
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c830c1723aa9..3f6f7d34e4fe 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1333,6 +1333,8 @@ in
 
   dro2midi = callPackage ../tools/audio/dro2midi { };
 
+  dro2imf = callPackage ../tools/audio/dro2imf { };
+
   dtools = callPackage ../development/tools/dtools { };
 
   dtrx = callPackage ../tools/compression/dtrx { };
