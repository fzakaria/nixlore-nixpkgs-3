From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nbd: fix segfault
Date: Thu, 10 Dec 2026 00:07:23 +0000
Message-ID: <600106.patch.33534bd08763@nixpkgs.nixlore.dev>
In-Reply-To: <600106@nixpkgs.nixlore.dev>
References: <600106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600106/commits/33534bd0876338d65e8ff770b7e36c3319b22d43
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because the PR has not yet been accepted upstream and the
change is trivial, let's just substitute for now.
---
 pkgs/by-name/nb/nbd/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/nb/nbd/package.nix b/pkgs/by-name/nb/nbd/package.nix
index 730b5f02bd78..2fed898a6952 100644
--- a/pkgs/by-name/nb/nbd/package.nix
+++ b/pkgs/by-name/nb/nbd/package.nix
@@ -43,6 +43,13 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "support/genver.sh" "echo ${finalAttrs.version}"
     substituteInPlace man/Makefile.am \
       --replace-fail "docbook2man" "docbook2man --sgml"
+
+    # fixes a segfault when using the short form -C option,
+    # from https://github.com/NetworkBlockDevice/nbd/pull/204
+    substituteInPlace args.c \
+      --replace-fail \
+      'static const char *short_opts = "-B:b:c:d:gH:hlnN:PpRSst:uVxy:T:C"' \
+      'static const char *short_opts = "-B:b:c:d:gH:hlnN:PpRSst:uVxy:T:C:"'
   '';
 
   nativeBuildInputs = [
