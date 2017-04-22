From: "romildo" <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] all-the-icons: init at 2.5.0
Date: Sat, 22 Apr 2017 13:15:29 +0000
Message-ID: <25112.patch.30c2e37925c9@nixpkgs.nixlore.dev>
In-Reply-To: <25112@nixpkgs.nixlore.dev>
References: <25112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25112/commits/30c2e37925c978d604b2c8fbce1bdfee0513a4c9
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/all-the-icons/default.nix | 27 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/data/fonts/all-the-icons/default.nix

diff --git a/pkgs/data/fonts/all-the-icons/default.nix b/pkgs/data/fonts/all-the-icons/default.nix
new file mode 100644
index 000000000000..487680e96558
--- /dev/null
+++ b/pkgs/data/fonts/all-the-icons/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  name = "all-the-icons-${version}";
+  version = "2.5.0";
+
+  src = fetchFromGitHub {
+    owner = "domtronn";
+    repo = "all-the-icons.el";
+    rev = version;
+    sha256 = "125qw96rzbkv39skxk5511jrcx9hxm0fqcmny6213wzswgdn37z3";
+  };
+
+  installPhase = ''
+    fontdir=$out/share/fonts/all-the-icons
+    mkdir -p $fontdir
+    cp -va fonts/*.ttf $fontdir
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/domtronn/all-the-icons.el";
+    description = "Fonts included in the Emacs package all-the-icons";
+    license = with licenses; [ asl20 mit ofl ];
+    platforms = platforms.all;
+    maintainers = [ maintainers.romildo ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 836eb3695c79..754b9163791d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12379,6 +12379,8 @@ with pkgs;
 
   adapta-backgrounds = callPackage ../data/misc/adapta-backgrounds { };
 
+  all-the-icons = callPackage ../data/fonts/all-the-icons { };
+
   andagii = callPackage ../data/fonts/andagii { };
 
   android-udev-rules = callPackage ../os-specific/linux/android-udev-rules { };
