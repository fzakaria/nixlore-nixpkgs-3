From: "=" <anothersms@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pixiewps: init at 1.2.2
Date: Tue, 25 Oct 2016 20:09:20 +0000
Message-ID: <19869.patch.8664d4c6ad1f@nixpkgs.nixlore.dev>
In-Reply-To: <19869@nixpkgs.nixlore.dev>
References: <19869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19869/commits/8664d4c6ad1f0c6f8031cb1628661cc7c42016da
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/pixiewps/default.nix | 26 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/tools/networking/pixiewps/default.nix

diff --git a/pkgs/tools/networking/pixiewps/default.nix b/pkgs/tools/networking/pixiewps/default.nix
new file mode 100644
index 000000000000..d9b44cc23116
--- /dev/null
+++ b/pkgs/tools/networking/pixiewps/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  name = "pixiewps-${version}";
+  version = "1.2.2";
+  src = fetchFromGitHub {
+    owner = "wiire";
+    repo = "pixiewps";
+    rev = "v${version}";
+    sha256 = "09znnj7p8cks7zxzklkdm4zy2qnp92vhngm9r0zfgawnl2b4r2aw";
+  };
+
+  preBuild = ''
+    cd src
+    substituteInPlace Makefile --replace "\$(DESTDIR)/usr" "$out"
+    substituteInPlace Makefile --replace "/local" ""
+  '';
+  
+  meta = {
+    description = "An offline WPS bruteforce utility";
+    homepage = https://github.com/wiire/pixiewps;
+    license = stdenv.lib.licenses.gpl3;
+    maintainer = stdenv.lib.maintainers.nico202;
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4402d1697638..e7d1a5232c1d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3222,6 +3222,8 @@ in
 
   pius = callPackage ../tools/security/pius { };
 
+  pixiewps = callPackage ../tools/networking/pixiewps {};
+
   pk2cmd = callPackage ../tools/misc/pk2cmd { };
 
   plantuml = callPackage ../tools/misc/plantuml { };
