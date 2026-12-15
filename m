From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ly: platforms.unix -> platforms.linux ++ platforms.*bsd
Date: Tue, 15 Dec 2026 14:38:48 +0000
Message-ID: <602794.patch.cccfab2d2ff1@nixpkgs.nixlore.dev>
In-Reply-To: <602794@nixpkgs.nixlore.dev>
References: <602794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602794/commits/cccfab2d2ff1985f557893157de186ff250be12b
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

exclude darwin based operating systems
---
 pkgs/by-name/ly/ly/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ly/ly/package.nix b/pkgs/by-name/ly/ly/package.nix
index 2545f38488e9..d0faaa2a2223 100644
--- a/pkgs/by-name/ly/ly/package.nix
+++ b/pkgs/by-name/ly/ly/package.nix
@@ -73,6 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       zacharyarnaise
     ];
-    platforms = lib.platforms.unix;
+    platforms =
+      lib.platforms.linux ++ lib.platforms.freebsd ++ lib.platforms.netbsd ++ lib.platforms.openbsd;
   };
 })
