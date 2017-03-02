From: "Gregor Kleen" <gkleen@yggdrasil.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nitpick: Init at 1.1
Date: Thu, 02 Mar 2017 13:39:56 +0000
Message-ID: <23389.patch.ad1ed16503a3@nixpkgs.nixlore.dev>
In-Reply-To: <23389@nixpkgs.nixlore.dev>
References: <23389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23389/commits/ad1ed16503a33a9f3f63791eeb93fed89c9dcc14
X-GitHub-Login: gkleen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/nitpick/default.nix    | 46 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  5 ++
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/applications/version-management/nitpick/default.nix

diff --git a/pkgs/applications/version-management/nitpick/default.nix b/pkgs/applications/version-management/nitpick/default.nix
new file mode 100644
index 000000000000..7c65a73ef798
--- /dev/null
+++ b/pkgs/applications/version-management/nitpick/default.nix
@@ -0,0 +1,46 @@
+{ fetchFromGitHub
+, python
+, wrapPython
+, stdenv
+}:
+
+stdenv.mkDerivation rec {
+  name = "nitpick-${version}";
+  version = "1.1";
+  src = fetchFromGitHub {
+    owner = "travisb-ca";
+    repo = "nitpick";
+    rev = version;
+    sha256 = "11gn6nc6ypwivy20bx1r0rm2giblwx6jv485zk875a9pdbcwbrf6";
+  };
+
+  buildInputs = [ python ];
+  nativeBuildInputs = [ wrapPython ];
+
+  installPhase = ''
+    mkdir -p $out/share/src
+    install -m 755 -t $out/share/src nitpick.py
+  
+    mkdir -p $out/bin
+    ln -s $out/share/src/nitpick.py $out/bin/nitpick
+  '';
+
+  postFixup = ''
+    buildPythonPath "$out"
+
+    patchPythonScript "$out/share/src/nitpick.py"
+  '';
+
+  meta = {
+    description = "A distributed issue tracker";
+    longDescription = ''
+      Nitpick is a distributed issue tracker. It helps keep track of which nits you
+      should pick. It's intended to be used with source code such that the issues can
+      follow the code via whatever VCS or distribution mechanism.
+    '';
+    homepage = http://travisbrown.ca/projects/nitpick/docs/nitpick.html;
+    license = with stdenv.lib.licenses; gpl2;
+    maintainers = [];
+    platforms = stdenv.lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f5230fd82907..99479137fa9e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14475,6 +14475,11 @@ with pkgs;
 
   ympd = callPackage ../applications/audio/ympd { };
 
+  nitpick = callPackage ../applications/version-management/nitpick {
+    python = python27;
+    inherit (python27Packages) wrapPython;
+  };
+
   nload = callPackage ../applications/networking/nload { };
 
   normalize = callPackage ../applications/audio/normalize { };
