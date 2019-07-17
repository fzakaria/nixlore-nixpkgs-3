From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] h3: fix darwin build
Date: Wed, 17 Jul 2019 01:39:33 +0000
Message-ID: <64962.patch.f307f9c9f254@nixpkgs.nixlore.dev>
In-Reply-To: <64962@nixpkgs.nixlore.dev>
References: <64962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64962/commits/f307f9c9f254cf93ca04720ab58a2d1dd894f68f
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disable linting as it uses clang-tidy, which isn't a cc-wrapper and
won't find our dependencies automatically.
---
 pkgs/development/misc/h3/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/misc/h3/default.nix b/pkgs/development/misc/h3/default.nix
index 22ada1205123..38a2f771baaa 100644
--- a/pkgs/development/misc/h3/default.nix
+++ b/pkgs/development/misc/h3/default.nix
@@ -18,6 +18,7 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [
     "-DBUILD_SHARED_LIBS=ON"
+    "-DENABLE_LINTING=OFF"
   ];
 
   meta = with stdenv.lib; {
