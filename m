From: "Wolfgang Meier" <womeier@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocqPackages.wasmcert: release version 2.2.2
Date: Thu, 17 Dec 2026 16:37:43 +0000
Message-ID: <603833.patch.a65874d83482@nixpkgs.nixlore.dev>
In-Reply-To: <603833@nixpkgs.nixlore.dev>
References: <603833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603833/commits/a65874d834820da8d23e9bd6ad2e0dfda36e6299
X-GitHub-Login: womeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocq-modules/wasmcert/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/rocq-modules/wasmcert/default.nix b/pkgs/development/rocq-modules/wasmcert/default.nix
index 505720ee17eb..5e291a93fbed 100644
--- a/pkgs/development/rocq-modules/wasmcert/default.nix
+++ b/pkgs/development/rocq-modules/wasmcert/default.nix
@@ -30,7 +30,7 @@ mkCoqDerivation {
     lib.switch
       [ coq.coq-version mathcomp-boot.version ]
       [
-        (case (lib.versions.range "9.2" "9.2") (lib.versions.range "2.4" "2.6") "2.2.1") # wasmcert 2.2.1 also supports Rocq 9.1 but would break CertiRocq
+        (case (lib.versions.range "9.2" "9.2") (lib.versions.range "2.4" "2.6") "2.2.2") # wasmcert 2.2.2 also supports Rocq 9.1 but would break CertiRocq
         (case (lib.versions.range "8.20" "9.1") (lib.versions.range "2.4" "2.5") "2.2.0")
       ]
       null;
@@ -38,6 +38,7 @@ mkCoqDerivation {
   release."2.1.0".hash = "sha256-k094mxDLLeelYP+ABm+dm6Y5YrachrbhNeZhfwLHNRo=";
   release."2.2.0".hash = "sha256-GsfNpXgCG6XGqDE+bekzwZsWIHyjDTzWRuNnjCtS/88=";
   release."2.2.1".hash = "sha256-RtJXfaX/04+BuMWjnq6PKOyNm5Ed5v/ZP71C9Q8iSVk=";
+  release."2.2.2".hash = "sha256-uK4Fbl6t3W6PJNZupJFDdRzmdLpg7gI7Y4YdxhXTTcw=";
 
   mlPlugin = true;
   useDune = true;
