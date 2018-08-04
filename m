From: "Alex Chapman" <alex@farfromthere.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] android-simg2img: init at 1.1.3
Date: Sat, 04 Aug 2018 06:33:55 +0000
Message-ID: <44444.patch.2b561637f2b4@nixpkgs.nixlore.dev>
In-Reply-To: <44444@nixpkgs.nixlore.dev>
References: <44444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44444/commits/2b561637f2b42e22f13448eac06002f5bf16bbfa
X-GitHub-Login: AJChapman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../filesystems/android-simg2img/default.nix  | 31 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/tools/filesystems/android-simg2img/default.nix

diff --git a/pkgs/tools/filesystems/android-simg2img/default.nix b/pkgs/tools/filesystems/android-simg2img/default.nix
new file mode 100644
index 000000000000..5eb06cf888e8
--- /dev/null
+++ b/pkgs/tools/filesystems/android-simg2img/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, fetchFromGitHub, zlib }:
+
+stdenv.mkDerivation rec {
+  name = "android-simg2img-${version}";
+  version = "1.1.3";
+
+  src = fetchFromGitHub {
+    owner = "anestisb";
+    repo  = "android-simg2img";
+    rev   = "02777ee356ecc38efcd480f8da535755d598cc30";
+    sha256 = "119gl9i61g2wr07hzv6mi1ihql6yd6pwq94ki2pgcpfbamv8f6si";
+  };
+
+  buildInputs = [ zlib ];
+
+  installPhase = ''
+      PREFIX="$out" make install
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Tool to convert Android sparse images to raw images";
+    longDescription = ''
+      Tool to convert Android sparse images to raw images.
+      Since image tools are not part of Android SDK, this standalone port of AOSP libsparse aims to avoid complex building chains.
+    '';
+    homepage = https://github.com/anestisb/android-simg2img;
+    license = licenses.asl20;
+    maintainers = [ maintainers.alexchapman ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dc1ecf53ab6d..10145fe3604e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -744,6 +744,8 @@ with pkgs;
 
   inherit (androidenv) androidndk;
 
+  android-simg2img = callPackage ../tools/filesystems/android-simg2img { };
+
   androidsdk = androidenv.androidsdk_8_0;
 
   androidsdk_extras = self.androidenv.androidsdk_8_0_extras;
