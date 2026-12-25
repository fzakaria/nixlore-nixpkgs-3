From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxxf86vm: enable structuredAttrs
Date: Fri, 25 Dec 2026 20:50:35 +0000
Message-ID: <607383.patch.6d30356b519d@nixpkgs.nixlore.dev>
In-Reply-To: <607383@nixpkgs.nixlore.dev>
References: <607383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607383/commits/6d30356b519d643efc457dd1a45f490bf853566c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxxf86vm/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libxxf86vm/package.nix b/pkgs/by-name/li/libxxf86vm/package.nix
index e7f342170eb6..f6927e435e7a 100644
--- a/pkgs/by-name/li/libxxf86vm/package.nix
+++ b/pkgs/by-name/li/libxxf86vm/package.nix
@@ -49,6 +49,8 @@ stdenv.mkDerivation (finalAttrs: {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Extension library for the XFree86-VidMode X extension";
     homepage = "https://gitlab.freedesktop.org/xorg/lib/libxxf86vm";
