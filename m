From: "romildo" <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adapta-backgrounds: init at 0.4.0.6
Date: Sat, 03 Dec 2016 01:05:06 +0000
Message-ID: <20877.patch.629b979227b6@nixpkgs.nixlore.dev>
In-Reply-To: <20877@nixpkgs.nixlore.dev>
References: <20877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20877/commits/629b979227b627293b839eebc9cafe31b682cee3
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/misc/adapta-backgrounds/default.nix | 23 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/data/misc/adapta-backgrounds/default.nix

diff --git a/pkgs/data/misc/adapta-backgrounds/default.nix b/pkgs/data/misc/adapta-backgrounds/default.nix
new file mode 100644
index 000000000000..72ee323030a9
--- /dev/null
+++ b/pkgs/data/misc/adapta-backgrounds/default.nix
@@ -0,0 +1,23 @@
+{ stdenv, fetchFromGitHub, autoreconfHook }:
+
+stdenv.mkDerivation rec {
+  name = "adapta-backgrounds-${version}";
+  version = "0.4.0.6";
+
+  src = fetchFromGitHub {
+    owner = "adapta-project";
+    repo = "adapta-backgrounds";
+    rev = version;
+    sha256 = "1yqxrwhjl6g92wm52kalbns41i2l5g45qbd4185b22crhbrn5x79";
+  };
+
+  nativeBuildInputs = [ autoreconfHook  ];
+
+  meta = with stdenv.lib; {
+    description = "A wallpaper collection for adapta-project";
+    homepage = https://github.com/adapta-project/adapta-backgrounds;
+    license = with licenses; [ gpl2 cc-by-sa-30 ];
+    platforms = platforms.all;
+    maintainers = [ maintainers.romildo ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 01d8593a676d..68faacc1ee88 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11690,6 +11690,8 @@ in
 
   ### DATA
 
+  adapta-backgrounds = callPackage ../data/misc/adapta-backgrounds { };
+
   andagii = callPackage ../data/fonts/andagii { };
 
   android-udev-rules = callPackage ../os-specific/linux/android-udev-rules { };
