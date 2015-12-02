From: "Robert Glossop" <robgssp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clfswm: fix contrib-dir path
Date: Wed, 02 Dec 2015 09:33:14 +0000
Message-ID: <11402.patch.cdfd370c9ee2@nixpkgs.nixlore.dev>
In-Reply-To: <11402@nixpkgs.nixlore.dev>
References: <11402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11402/commits/cdfd370c9ee272da2a3f157bfa26ad45d2b6242b
X-GitHub-Login: robgssp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/clfswm/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/window-managers/clfswm/default.nix b/pkgs/applications/window-managers/clfswm/default.nix
index ec9009493920..3b07bc5a654d 100644
--- a/pkgs/applications/window-managers/clfswm/default.nix
+++ b/pkgs/applications/window-managers/clfswm/default.nix
@@ -24,6 +24,12 @@ stdenv.mkDerivation rec {
   # Stripping destroys the generated SBCL image
   dontStrip = true;
 
+  configurePhase = ''
+    substituteInPlace load.lisp --replace \
+      ";; (setf *contrib-dir* \"/usr/local/lib/clfswm/\")" \
+      "(setf *contrib-dir* \"$out/lib/clfswm/\")"
+  '';
+
   installPhase = ''
     mkdir -pv $out/bin
     make DESTDIR=$out install
