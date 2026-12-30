From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] throne: 1.4.7 -> 1.5.0
Date: Wed, 30 Dec 2026 10:08:07 +0000
Message-ID: <609376.patch.d2d996bcb5e5@nixpkgs.nixlore.dev>
In-Reply-To: <609376@nixpkgs.nixlore.dev>
References: <609376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609376/commits/d2d996bcb5e551307a99028cd39ab9857359311f
X-GitHub-Login: Mahdi-zarei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/throne/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/th/throne/package.nix b/pkgs/by-name/th/throne/package.nix
index 8e82820db97e..97af0768b056 100644
--- a/pkgs/by-name/th/throne/package.nix
+++ b/pkgs/by-name/th/throne/package.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "throne";
-  version = "1.4.7";
+  version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "throneproj";
     repo = "Throne";
     tag = finalAttrs.version;
-    hash = "sha256-1a/CtwUQacpw2hBVDUfOjriyBY5pucBjHog6QlGGeJQ=";
+    hash = "sha256-OOejAbQC/1FjXvEQAj/vrxl8K8zj8KeMJ7P2jNUz790=";
   };
 
   # This is updated to the latest revision every time the update script is run
@@ -33,8 +33,8 @@ stdenv.mkDerivation (finalAttrs: {
     name = "throne-${finalAttrs.version}-srslist";
     owner = "throneproj";
     repo = "routeprofiles";
-    rev = "e741f5b3de438793ce379ab813c7a211f84fb34b";
-    hash = "sha256-CEdEWXmw92A9c2yln0wcAPE8ggCiZFHlDIXJBYSM9Mg=";
+    rev = "4e27a6f09de375fd8fdec59889265a9c79c310f8";
+    hash = "sha256-rjVZwTsWVntIuaiUZofN0VFn1sLVPnIqNjTVELeRLGQ=";
   };
 
   # NKR_ELEVATION_HINT contains spaces
@@ -112,7 +112,7 @@ stdenv.mkDerivation (finalAttrs: {
     # the main package has no tests, checkPhase would only rebuild all deps without -trimpath
     doCheck = false;
 
-    vendorHash = "sha256-RJ1rw9uXifLjDDnmenEtuSUluPr6ywOWQBXHG/BU43s=";
+    vendorHash = "sha256-cdV6QgncalBxWQxRry3FJ1/0x1eznM1HHJSr56Qpfdo=";
 
     nativeBuildInputs = [
       protobuf
