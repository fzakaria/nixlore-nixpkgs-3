From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] darktable: install documentation to own directory
Date: Mon, 23 Mar 2020 22:16:33 +0000
Message-ID: <83248.patch.8a5d77433555@nixpkgs.nixlore.dev>
In-Reply-To: <83248@nixpkgs.nixlore.dev>
References: <83248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83248/commits/8a5d77433555e16d995bdf6feb54ce7cfdc1efd0
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before the documentation files would end up directly under
`share/doc`.
---
 pkgs/applications/graphics/darktable/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/graphics/darktable/default.nix b/pkgs/applications/graphics/darktable/default.nix
index 771e6677b170..c661d2409221 100644
--- a/pkgs/applications/graphics/darktable/default.nix
+++ b/pkgs/applications/graphics/darktable/default.nix
@@ -29,6 +29,7 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [
     "-DBUILD_USERMANUAL=False"
+    "-DCMAKE_INSTALL_DOCDIR=share/doc/${pname}"
   ] ++ stdenv.lib.optionals stdenv.isDarwin [
     "-DUSE_COLORD=OFF"
     "-DUSE_KWALLET=OFF"
