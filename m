From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ladspa-sdk: enable structuredAttrs, modernize
Date: Mon, 14 Dec 2026 22:54:36 +0000
Message-ID: <602537.patch.d9b6f77b0888@nixpkgs.nixlore.dev>
In-Reply-To: <602537@nixpkgs.nixlore.dev>
References: <602537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602537/commits/d9b6f77b08889dea05816e39addcd8743f9b350a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/ladspa-sdk/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/la/ladspa-sdk/package.nix b/pkgs/by-name/la/ladspa-sdk/package.nix
index 98b8d4972222..d38a4659c570 100644
--- a/pkgs/by-name/la/ladspa-sdk/package.nix
+++ b/pkgs/by-name/la/ladspa-sdk/package.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
   patchPhase = ''
     sed -i 's@/usr/@$(out)/@g'  Makefile
     substituteInPlace Makefile \
-      --replace /tmp/test.wav $NIX_BUILD_TOP/${finalAttrs.sourceRoot}/test.wav
+      --replace-fail /tmp/test.wav $NIX_BUILD_TOP/${finalAttrs.sourceRoot}/test.wav
   '';
 
   makeFlags = [
@@ -38,6 +38,8 @@ stdenv.mkDerivation (finalAttrs: {
   # it's probably still useful to run the part that creates the file.
   doCheck = true;
 
+  __structuredAttrs = true;
+
   meta = {
     description = "SDK for the LADSPA audio plugin standard";
     longDescription = ''
