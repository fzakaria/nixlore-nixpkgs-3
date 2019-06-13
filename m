From: "Pierre" <github@dyn.matri.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] fmt: fix generated cmake manifest
Date: Thu, 13 Jun 2019 18:36:11 +0000
Message-ID: <63097.patch.d9b030c25d74@nixpkgs.nixlore.dev>
In-Reply-To: <63097@nixpkgs.nixlore.dev>
References: <63097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63097/commits/d9b030c25d74f68f2c2e045149be47f0bfb4260d
X-GitHub-Login: pierreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/fmt/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/fmt/default.nix b/pkgs/development/libraries/fmt/default.nix
index 6974adf74cec..224bbf6e638c 100644
--- a/pkgs/development/libraries/fmt/default.nix
+++ b/pkgs/development/libraries/fmt/default.nix
@@ -13,6 +13,11 @@ stdenv.mkDerivation rec {
 
   outputs = [ "out" "dev" ];
 
+  postInstall = ''
+      substituteInPlace $out/lib/cmake/fmt/fmt-targets.cmake \
+          --replace "\''${_IMPORT_PREFIX}/include" "$dev/include"
+    '';
+
   nativeBuildInputs = [ cmake ];
 
   cmakeFlags = [
