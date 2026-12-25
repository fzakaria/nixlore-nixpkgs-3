From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] freeglut: enable structuredAttrs
Date: Fri, 25 Dec 2026 20:55:45 +0000
Message-ID: <607390.patch.29c5261b637e@nixpkgs.nixlore.dev>
In-Reply-To: <607390@nixpkgs.nixlore.dev>
References: <607390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607390/commits/29c5261b637eb54a7e35e0a0540ac9a1254a4ec7
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freeglut/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fr/freeglut/package.nix b/pkgs/by-name/fr/freeglut/package.nix
index 08bd87099961..f9473289410b 100644
--- a/pkgs/by-name/fr/freeglut/package.nix
+++ b/pkgs/by-name/fr/freeglut/package.nix
@@ -54,6 +54,8 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Create and manage windows containing OpenGL contexts";
     longDescription = ''
