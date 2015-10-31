From: =?utf-8?q?Llu=C3=ADs_Batlle_i_Rossell?= <viric@viric.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] Fix my-env so it includes gcc, as it used to do.
Date: Sat, 31 Oct 2015 13:00:45 +0000
Message-ID: <10748.patch.fc80b21fd611@nixpkgs.nixlore.dev>
In-Reply-To: <10748@nixpkgs.nixlore.dev>
References: <10748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10748/commits/fc80b21fd611a09aad02b2f37a85979578d6a50e
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a reaction to 1014620bcec75f07ee8836f517cf6aa7dd66b4c3, that
moved some paths from nix source to the builder.sh of stdenv.

(cherry picked from commit 263c13481cc19ee04079c8a75d0c58b74bbd8a0f)
---
 pkgs/misc/my-env/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/my-env/default.nix b/pkgs/misc/my-env/default.nix
index ce7813b237cb..6599f44be3a7 100644
--- a/pkgs/misc/my-env/default.nix
+++ b/pkgs/misc/my-env/default.nix
@@ -64,7 +64,7 @@
 mkDerivation {
   # The setup.sh script from stdenv will expect the native build inputs in
   # the nativeBuildInputs environment variable.
-  nativeBuildInputs = [ ] ++ buildInputs;
+  nativeBuildInputs = stdenv.defaultNativeBuildInputs ++ buildInputs;
   # Trick to bypass the stdenv usual change of propagatedBuildInputs => propagatedNativeBuildInputs
   propagatedBuildInputs2 = propagatedBuildInputs;
 
@@ -89,7 +89,7 @@ mkDerivation {
         "$setupNew" > "$s"
     cat >> "$out/dev-envs/''${name/env-/}" << EOF
       nativeBuildInputs="$nativeBuildInputs"
-      propagatedBuildInputs="$propagatedBuildInputs2"
+      propagatedNativeBuildInputs="$propagatedBuildInputs2"
       # the setup-new script wants to write some data to a temp file.. so just let it do that and tidy up afterwards
       tmp="\$("${pkgs.coreutils}/bin/mktemp" -d)"
       NIX_BUILD_TOP="\$tmp"
