From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] uzdoom: add update script
Date: Fri, 18 Dec 2026 16:06:47 +0000
Message-ID: <604271.patch.7c5a90d23bda@nixpkgs.nixlore.dev>
In-Reply-To: <604271@nixpkgs.nixlore.dev>
References: <604271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604271/commits/7c5a90d23bda081c5f99a07f55c00e966b13f8c4
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uz/uzdoom/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/uz/uzdoom/package.nix b/pkgs/by-name/uz/uzdoom/package.nix
index bdd9fc536295..7fc19dfd175b 100644
--- a/pkgs/by-name/uz/uzdoom/package.nix
+++ b/pkgs/by-name/uz/uzdoom/package.nix
@@ -15,6 +15,7 @@
   moltenvk,
   mpg123,
   ninja,
+  nix-update-script,
   openal,
   pkg-config,
   python3,
@@ -108,6 +109,8 @@ stdenv.mkDerivation (finalAttrs: {
       --set LD_LIBRARY_PATH ${lib.makeLibraryPath [ vulkan-loader ]}
   '';
 
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version-regex=(^[0-9.]+$)" ]; };
+
   meta = {
     description = "Modern, feature-rich source port for the classic game DOOM";
     longDescription = ''
