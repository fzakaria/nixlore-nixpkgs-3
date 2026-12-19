From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] cryptomator: remove workaround for date not within range error
Date: Sat, 19 Dec 2026 17:10:39 +0000
Message-ID: <604730.patch.435e0bd7b266@nixpkgs.nixlore.dev>
In-Reply-To: <604730@nixpkgs.nixlore.dev>
References: <604730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604730/commits/435e0bd7b26648d76961ce19d9742eb77c274aed
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to be no longer needed, Maven hash and build output is unchanged.

(cherry picked from commit 4f3fcc52a3cb93910a8d7a091aaf9eb4dae0e74e)
---
 pkgs/by-name/cr/cryptomator/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/cr/cryptomator/package.nix b/pkgs/by-name/cr/cryptomator/package.nix
index 25dca20dfde5..78184d589c70 100644
--- a/pkgs/by-name/cr/cryptomator/package.nix
+++ b/pkgs/by-name/cr/cryptomator/package.nix
@@ -30,12 +30,6 @@ maven.buildMavenPackage (finalAttrs: {
   mvnJdk = jdk;
   mvnParameters = "-Dmaven.test.skip=true -Plinux-x86_64";
   mvnHash = "sha256-wDkGKkTgodH+jKO07M3C2bpuRsCUAB6p3ci1mRxbeVU=";
-  mvnFetchExtraArgs.env = {
-    inherit (finalAttrs.env) SOURCE_DATE_EPOCH;
-  };
-
-  # fix for "date 1980-01-01T00:00:00Z is not within the valid range 1980-01-01T00:00:02Z to 2099-12-31T23:59:59Z"
-  env.SOURCE_DATE_EPOCH = 315532802; # 1980-01-01T00:00:02Z
 
   nativeBuildInputs = [
     autoPatchelfHook
