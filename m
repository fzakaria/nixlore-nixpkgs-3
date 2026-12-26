From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cfitsio: enable strictDeps
Date: Sat, 26 Dec 2026 14:59:47 +0000
Message-ID: <607665.patch.4ab802e362e3@nixpkgs.nixlore.dev>
In-Reply-To: <607665@nixpkgs.nixlore.dev>
References: <607665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607665/commits/4ab802e362e3fc8cf0525796df32e24b7f8904f7
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cf/cfitsio/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/cf/cfitsio/package.nix b/pkgs/by-name/cf/cfitsio/package.nix
index 2159a261404b..ca634ad98ba7 100644
--- a/pkgs/by-name/cf/cfitsio/package.nix
+++ b/pkgs/by-name/cf/cfitsio/package.nix
@@ -45,6 +45,8 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
   ];
 
+  strictDeps = true;
+
   cmakeFlags = [
     "-DUSE_PTHREADS=ON"
     "-DTESTS=ON"
