From: "Ashley Gillman" <ashley.gillman@csiro.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] mrtrix3: patchShebangs in configurePhase Needed for sandbox build.
Date: Mon, 15 Jan 2018 08:06:43 +0000
Message-ID: <33892.patch.8d4b4b138f4b@nixpkgs.nixlore.dev>
In-Reply-To: <33892@nixpkgs.nixlore.dev>
References: <33892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33892/commits/8d4b4b138f4bffcd6b676559fccfbde6c0642f43
X-GitHub-Login: ashgillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/biology/mrtrix/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/science/biology/mrtrix/default.nix b/pkgs/applications/science/biology/mrtrix/default.nix
index 4ee5e28f6683..0059f50ee69e 100644
--- a/pkgs/applications/science/biology/mrtrix/default.nix
+++ b/pkgs/applications/science/biology/mrtrix/default.nix
@@ -36,6 +36,7 @@ stdenv.mkDerivation rec {
   EIGEN_CFLAGS = "-isystem ${eigen}/include/eigen3";
   dontAddPrefix = true;
   configurePhase = ''
+    patchShebangs .
     runHook preConfigure
     LD=$CXX ./configure
   '';
