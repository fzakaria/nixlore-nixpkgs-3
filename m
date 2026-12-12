From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] nftables: enable strictDeps, structuredAttrs, modernize
Date: Sat, 12 Dec 2026 15:19:34 +0000
Message-ID: <601400.patch.2337e46a17fd@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/2337e46a17fd9c60b6cb53797d486af620d52f03
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151934.2Z5orZ0rhDfe-9lQ1i9vN2iK2f6BUkfow2J37wOVNzQ@z>

---
 pkgs/by-name/nf/nftables/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nf/nftables/package.nix b/pkgs/by-name/nf/nftables/package.nix
index 6ba71a0b4b8b..ad54c7d7cb53 100644
--- a/pkgs/by-name/nf/nftables/package.nix
+++ b/pkgs/by-name/nf/nftables/package.nix
@@ -24,14 +24,15 @@
   nixosTests,
   gitUpdater,
   ncurses,
+  testers,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   version = "1.1.7";
   pname = "nftables";
 
   src = fetchurl {
-    url = "https://netfilter.org/projects/nftables/files/${pname}-${version}.tar.xz";
+    url = "https://netfilter.org/projects/nftables/files/nftables-${finalAttrs.version}.tar.xz";
     hash = "sha256-pvvwYNjU//ABUXorlPNWu0Nmv78Lo2Y2b50nzDjKpY8=";
   };
 
@@ -66,6 +67,8 @@ stdenv.mkDerivation rec {
   ++ lib.optional withCli libedit
   ++ lib.optional withXtables iptables;
 
+  strictDeps = true;
+
   env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isStatic "-lncursesw";
 
   configureFlags = [
@@ -80,6 +83,7 @@ stdenv.mkDerivation rec {
   passthru.tests = {
     inherit (nixosTests) firewall-nftables;
     nat = { inherit (nixosTests.nat.nftables) firewall standalone; };
+    pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
   passthru.updateScript = gitUpdater {
@@ -87,6 +91,8 @@ stdenv.mkDerivation rec {
     rev-prefix = "v";
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Project that aims to replace the existing {ip,ip6,arp,eb}tables framework";
     homepage = "https://netfilter.org/projects/nftables/";
@@ -94,5 +100,6 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ izorkin ];
     mainProgram = "nft";
+    pkgConfigModules = [ "libnftables" ];
   };
-}
+})
