From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] affine: unpin nodejs version
Date: Sun, 20 Dec 2026 04:33:23 +0000
Message-ID: <604938.patch.8615e3a9ece4@nixpkgs.nixlore.dev>
In-Reply-To: <604938@nixpkgs.nixlore.dev>
References: <604938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604938/commits/8615e3a9ece4f34bef928a5ca2120adfe139ce76
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e3184cb25c2cb31816870fe028691abec70856d8)
---
 pkgs/by-name/af/affine/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/af/affine/package.nix b/pkgs/by-name/af/affine/package.nix
index dcdb19173fd6..05e9592c1399 100644
--- a/pkgs/by-name/af/affine/package.nix
+++ b/pkgs/by-name/af/affine/package.nix
@@ -6,7 +6,7 @@
   substitute,
   rustPlatform,
   electron,
-  nodejs_22,
+  nodejs,
   yarn-berry_4,
   cacert,
   writableTmpDirAsHomeHook,
@@ -29,7 +29,6 @@ let
   hostPlatform = stdenvNoCC.hostPlatform;
   nodePlatform = hostPlatform.node.platform;
   nodeArch = hostPlatform.node.arch;
-  nodejs = nodejs_22;
   yarn-berry = yarn-berry_4.override { inherit nodejs; };
   productName = if buildType != "stable" then "AFFiNE-${buildType}" else "AFFiNE";
   binName = lib.toLower productName;
