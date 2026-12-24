From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sonarqube-cli: 1.14.0.18819 -> 1.15.0.19232
Date: Thu, 24 Dec 2026 14:17:28 +0000
Message-ID: <606935.patch.7ce91c27bc97@nixpkgs.nixlore.dev>
In-Reply-To: <606935@nixpkgs.nixlore.dev>
References: <606935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606935/commits/7ce91c27bc975fd2141894dc3c7d04eb34dd2593
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sonarqube-cli/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/so/sonarqube-cli/package.nix b/pkgs/by-name/so/sonarqube-cli/package.nix
index 88e9d5deb9c9..9d15f52a41d3 100644
--- a/pkgs/by-name/so/sonarqube-cli/package.nix
+++ b/pkgs/by-name/so/sonarqube-cli/package.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "sonarqube-cli";
-  version = "1.14.0.18819";
+  version = "1.15.0.19232";
 
   src =
     let
@@ -27,15 +27,15 @@ stdenv.mkDerivation (finalAttrs: {
     {
       x86_64-linux = fetchurl {
         url = "${baseUrl}/linux/sonarqube-cli-${finalAttrs.version}-linux-x86-64.bin";
-        hash = "sha256-xTtttyryOGVUpnD09tz4S0Sn55fBa60WhL8lRF5kWM0=";
+        hash = "sha256-fOuuc9Qo4MttY3DknWz7O+SjjEH7jRxd2z2hzPOzwIo=";
       };
       aarch64-linux = fetchurl {
         url = "${baseUrl}/linux/sonarqube-cli-${finalAttrs.version}-linux-arm64.bin";
-        hash = "sha256-ORtTS3j9k1t5MHmt74dM5DC0TPf5R06txwyWcZYzGtA=";
+        hash = "sha256-q3xY9KCJ07PlrB7oMNyxc1mKp6kvDzBAcIipm0pzif8=";
       };
       aarch64-darwin = fetchurl {
         url = "${baseUrl}/macos/sonarqube-cli-${finalAttrs.version}-macos-arm64.bin";
-        hash = "sha256-8AQlEkYG9rToJE1TbgcPC7zsHsNMTIZgx9KdHzwuYns=";
+        hash = "sha256-PPQzWXJVM/pGkfOvhT25YgY0glOx20iPA73C56faT6I=";
       };
     }
     .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
