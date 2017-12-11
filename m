From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] projectlibre: init at 1.7.0
Date: Mon, 11 Dec 2017 19:32:58 +0000
Message-ID: <32575.patch.294f79f13fee@nixpkgs.nixlore.dev>
In-Reply-To: <32575@nixpkgs.nixlore.dev>
References: <32575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32575/commits/294f79f13fee1f27a907a10d5c00126e5c0f6327
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../office/projectlibre/default.nix           | 40 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/applications/office/projectlibre/default.nix

diff --git a/pkgs/applications/office/projectlibre/default.nix b/pkgs/applications/office/projectlibre/default.nix
new file mode 100644
index 000000000000..42ad151a858d
--- /dev/null
+++ b/pkgs/applications/office/projectlibre/default.nix
@@ -0,0 +1,40 @@
+{ stdenv, fetchurl, jre, coreutils, which }:
+
+stdenv.mkDerivation rec {
+  name = "projectlibre-${version}";
+  version = "1.7.0";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/project/projectlibre/ProjectLibre/1.7/${name}.tar.gz";
+    sha256 = "0h92h8ybn9z9y1ra2lanaac0504h2gpb77kp09lnja6sjvfsgidb";
+  };
+
+  installPhase = ''
+    mkdir -p "$out/bin"
+    mkdir -p "$out/lib/projectlibre"
+    mkdir -p "$out/share/doc/projectlibre"
+
+    cp -R lib \
+        projectlibre.jar \
+        projectlibre.sh \
+        "$out/lib/projectlibre"
+
+    cp -R license "$out/share/doc/projectlibre"
+
+    cat >"$out/bin/projectlibre" << EOF
+    #!${stdenv.shell}
+    # Add PATH at the end so projectlibre can find a browser
+    export "PATH=${jre}/bin:${coreutils}/bin:${which}/bin:\$PATH"
+    exec "$out/lib/projectlibre/projectlibre.sh"
+    EOF
+    chmod +x "$out/bin/projectlibre"
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = "https://www.projectlibre.com/";
+    description = "Open source project management software";
+    license = licenses.cpal10;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.bjornfor ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2b50df01211d..6a61e377243d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15993,6 +15993,8 @@ with pkgs;
 
   polybar = callPackage ../applications/misc/polybar { };
 
+  projectlibre = callPackage ../applications/office/projectlibre { };
+
   ptex = callPackage ../development/libraries/ptex {};
 
   rssguard = libsForQt5.callPackage ../applications/networking/feedreaders/rssguard { };
