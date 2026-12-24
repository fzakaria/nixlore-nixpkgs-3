From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] ecwolf: use FluidR3_GM.sf2
Date: Thu, 24 Dec 2026 03:00:54 +0000
Message-ID: <606757.patch.ea43108f180b@nixpkgs.nixlore.dev>
In-Reply-To: <606757@nixpkgs.nixlore.dev>
References: <606757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606757/commits/ea43108f180b5b643dd66e54f7e735abac35b535
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ec/ecwolf/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ec/ecwolf/package.nix b/pkgs/by-name/ec/ecwolf/package.nix
index c2141d076973..1cedddddb198 100644
--- a/pkgs/by-name/ec/ecwolf/package.nix
+++ b/pkgs/by-name/ec/ecwolf/package.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace tools/updaterevision/UpdateRevision.cmake \
       --replace-fail "<unknown version>" "${finalAttrs.src.tag}"
     substituteInPlace src/id_sd.cpp \
-      --replace-fail "/usr/share/sounds/sf2/FluidR3_GM.sf2" "${soundfont-fluid}/share/soundfonts/FluidR3_GM2-2.sf2"
+      --replace-fail "/usr/share/sounds/sf2/FluidR3_GM.sf2" "${soundfont-fluid}/share/soundfonts/FluidR3_GM.sf2"
   '';
 
   nativeBuildInputs = [
