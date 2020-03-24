From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildFHSUserEnv: use -a "$0" in almost last exec
Date: Tue, 24 Mar 2020 14:55:49 +0000
Message-ID: <83296.patch.e20b483c3510@nixpkgs.nixlore.dev>
In-Reply-To: <83296@nixpkgs.nixlore.dev>
References: <83296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83296/commits/e20b483c3510d78f3fd29a163266a51da0726a81
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/build-fhs-userenv/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/build-fhs-userenv/default.nix b/pkgs/build-support/build-fhs-userenv/default.nix
index e7db6a75297d..3ec8f52d97a9 100644
--- a/pkgs/build-support/build-fhs-userenv/default.nix
+++ b/pkgs/build-support/build-fhs-userenv/default.nix
@@ -20,7 +20,7 @@ let
     shift
 
     source /etc/profile
-    exec ${run} "$@"
+    exec -a "$0" ${run} "$@"
   '';
 
 in runCommandLocal name {
