From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] containerd: enable criu, remove uneeded dependencies
Date: Sat, 21 May 2016 16:25:03 +0000
Message-ID: <15593.patch.e9e6ed4afe16@nixpkgs.nixlore.dev>
In-Reply-To: <15593@nixpkgs.nixlore.dev>
References: <15593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15593/commits/e9e6ed4afe1646f92153b3d5091a8659ff16b52b
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/virtualization/containerd/default.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/virtualization/containerd/default.nix b/pkgs/applications/virtualization/containerd/default.nix
index a08ad4cc6939..deaf4e948328 100644
--- a/pkgs/applications/virtualization/containerd/default.nix
+++ b/pkgs/applications/virtualization/containerd/default.nix
@@ -1,5 +1,4 @@
-{ stdenv, fetchFromGitHub
-, go, libapparmor, apparmor-parser, libseccomp }:
+{ stdenv, fetchFromGitHub, makeWrapper, go, runc, criu }:
 
 with stdenv.lib;
 
@@ -14,19 +13,16 @@ stdenv.mkDerivation rec {
     sha256 = "07axhrvy45zwnsrvr2618227bzrnqdcjdl7j0mnrhvlryypiic0l";
   };
 
-  buildInputs = [ go libapparmor libseccomp ];
-
-  makeFlags = ''BUILDTAGS+=seccomp BUILDTAGS+=apparmor'';
+  buildInputs = [ makeWrapper go ];
 
   preBuild = ''
     ln -s $(pwd) vendor/src/github.com/docker/containerd
-    substituteInPlace vendor/src/github.com/opencontainers/runc/libcontainer/apparmor/apparmor.go \
-        --replace /sbin/apparmor_parser ${apparmor-parser}/bin/apparmor_parser
   '';
 
   installPhase = ''
     mkdir -p $out/bin
     cp bin/* $out/bin
+    wrapProgram $out/bin/containerd --prefix PATH : "${runc}/bin:${criu}/bin:$out/bin"
   '';
 
   meta = with stdenv.lib; {
