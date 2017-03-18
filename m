From: "Philipp Hausmann" <ph_git@314.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/20] init slimserver
Date: Sat, 18 Mar 2017 12:10:00 +0000
Message-ID: <24008.patch.ffa3dbeee123@nixpkgs.nixlore.dev>
In-Reply-To: <24008@nixpkgs.nixlore.dev>
References: <24008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24008/commits/ffa3dbeee1238729af81c4d41fa083007ca39923
X-GitHub-Login: phile314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/slimserver/default.nix | 47 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 ++
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/servers/slimserver/default.nix

diff --git a/pkgs/servers/slimserver/default.nix b/pkgs/servers/slimserver/default.nix
new file mode 100644
index 000000000000..f455db2abb01
--- /dev/null
+++ b/pkgs/servers/slimserver/default.nix
@@ -0,0 +1,47 @@
+{ stdenv, fetchFromGitHub
+, makeWrapper
+#, sqlite, expat, mp4v2, flac, spidermonkey_1_8_5, taglib, libexif, curl, ffmpeg, file
+, perl, perlPackages }:
+
+stdenv.mkDerivation rec {
+  name = "slimserver-${version}";
+  version = "7.9";
+
+  src = fetchFromGitHub {
+    owner  = "Logitech";
+    repo   = "slimserver";
+    rev    = "095dd886a01e56a1ffe1b2ea31bb290d17c83948";
+    sha256 = "06s945spxh6j4g0l1k6cxpq04011ad4swgqd2in87c86sf6bm445";
+  };
+
+  buildInputs = [
+    makeWrapper
+    perl
+    perlPackages.Log4Perl
+    perlPackages.AudioScan
+    perlPackages.ImageScale
+  ];
+
+  buildPhase = ''
+  '';
+
+  installPhase = ''
+    cp -r . $out
+  '';
+  
+  postFixup = ''
+    wrapProgram $out/slimserver.pl \
+      --set PERL5LIB "${with perlPackages; stdenv.lib.makePerlPath [
+      Log4Perl
+      ]}"
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/Logitech/slimserver;
+    description = "Server for Logitech Squeezebox players. This server is also called Logitech Media Server";
+    # TODO: not all source code is under gpl2!
+    license = licenses.gpl2;
+    maintainers = [ maintainers.phile314 ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1c3a78d44f68..e32e36a18f81 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10896,6 +10896,8 @@ with pkgs;
 
   sipwitch = callPackage ../servers/sip/sipwitch { };
 
+  slimserver = callPackage ../servers/slimserver { };
+
   smcroute = callPackage ../servers/smcroute { };
 
   spawn_fcgi = callPackage ../servers/http/spawn-fcgi { };
