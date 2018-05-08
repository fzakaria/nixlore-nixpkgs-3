From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] 1password: nitpicks
Date: Tue, 08 May 2018 01:36:25 +0000
Message-ID: <40158.patch.804a503954e8@nixpkgs.nixlore.dev>
In-Reply-To: <40158@nixpkgs.nixlore.dev>
References: <40158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40158/commits/804a503954e862d27d3e8468464b31aa4e1f94ff
X-GitHub-Login: joelburget
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/1password/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/misc/1password/default.nix b/pkgs/applications/misc/1password/default.nix
index d72388eea389..b0b6111b334a 100644
--- a/pkgs/applications/misc/1password/default.nix
+++ b/pkgs/applications/misc/1password/default.nix
@@ -1,8 +1,6 @@
-{ stdenv, lib, fetchzip, makeWrapper }:
+{ stdenv, fetchzip, makeWrapper }:
 
-let
-
-in stdenv.mkDerivation rec {
+stdenv.mkDerivation rec {
   name = "1password-${version}";
   version = "0.4";
   src = if stdenv.system == "i686-linux" then fetchzip {
@@ -14,6 +12,7 @@ in stdenv.mkDerivation rec {
     sha256 = "15cv8xi4slid9jicdmc5xx2r9ag63wcx1mn7hcgzxbxbhyrvwhyf";
     stripRoot = false;
   };
+
   nativeBuildInputs = [ makeWrapper ];
   installPhase = ''
     mkdir -p $out/bin
@@ -24,7 +23,8 @@ in stdenv.mkDerivation rec {
       --argv0 op \
       --add-flags $out/share/1password/op
   '';
-  meta = with lib; {
+
+  meta = with stdenv.lib; {
     description = "1Password command-line tool";
     homepage    = "https://blog.agilebits.com/2017/09/06/announcing-the-1password-command-line-tool-public-beta/";
     maintainers = with maintainers; [ joelburget ];
