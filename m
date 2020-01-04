From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] h3: fix darwin build
Date: Sat, 04 Jan 2020 19:56:47 +0000
Message-ID: <76952.patch.1c41b9b68e02@nixpkgs.nixlore.dev>
In-Reply-To: <76952@nixpkgs.nixlore.dev>
References: <76952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76952/commits/1c41b9b68e02d04cee326e092c511bc7454ddec9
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
