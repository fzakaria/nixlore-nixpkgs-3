From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [WIP] Add mkcast
Date: Fri, 13 Feb 2015 19:40:53 +0000
Message-ID: <6333.patch.c013550c6604@nixpkgs.nixlore.dev>
In-Reply-To: <6333@nixpkgs.nixlore.dev>
References: <6333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6333/commits/c013550c66046f9e4adda868f48bbff6a1ba07b6
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mkcast/default.nix | 32 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/applications/video/mkcast/default.nix

diff --git a/pkgs/applications/video/mkcast/default.nix b/pkgs/applications/video/mkcast/default.nix
new file mode 100644
index 000000000000..e95d02ea9bac
--- /dev/null
+++ b/pkgs/applications/video/mkcast/default.nix
@@ -0,0 +1,32 @@
+{ stdenv, fetchFromGitHub, wmctrl, pythonPackages, byzanz, xdpyinfo, makeWrapper, gtk, xorg }:
+
+let
+  rev = "73ad00d937ff62aa6eac70a1fa352ec50790bbd8";
+in stdenv.mkDerivation rec {
+  name = "mkcast-${rev}";
+
+  src = fetchFromGitHub {
+    owner = "KeyboardFire";
+    repo = "mkcast";
+    inherit rev;
+    sha256 = "0g1q87p6flpjh4xl2zqmb5n08zlwcm3pvk08pva4glmnnayplncb";
+  };
+
+  buildInputs = with pythonPackages; [ makeWrapper pygtk gtk xlib ];
+
+  installPhase = ''
+    sed -i 's/2>&1//' mkcast
+    sed -i 's@2> /dev/null@@' mkcast
+    sed -i 's@screenkey/screenkey@../screenkey/screenkey@' mkcast
+    install -Dm 755 mkcast $out/bin/mkcast
+    install -Dm 755 newcast $out/bin/newcast
+    cp -R screenkey $out/
+
+    for f in $out/bin/*; do
+      wrapProgram $f --prefix PATH : "${xdpyinfo}/bin:${wmctrl}/bin/:${byzanz}/bin/:$out/bin"
+    done
+
+    wrapProgram $out/screenkey/screenkey --prefix PATH : "${xorg.xmodmap}/bin"\
+      --prefix PYTHONPATH : "$PYTHONPATH"
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a40f943f99d7..7288402ab9e7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1707,6 +1707,8 @@ let
   morituri = callPackage ../applications/audio/morituri { };
 
   most = callPackage ../tools/misc/most { };
+ 
+  mkcast = callPackage ../applications/video/mkcast { };
 
   multitail = callPackage ../tools/misc/multitail { };
 
