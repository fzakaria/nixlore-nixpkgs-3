From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cc-wrapper: take meta.mainProgram from the compiler, not the wrapper name
Date: Mon, 21 Dec 2026 12:14:51 +0000
Message-ID: <605487.patch.08cfdcc33ba4@nixpkgs.nixlore.dev>
In-Reply-To: <605487@nixpkgs.nixlore.dev>
References: <605487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605487/commits/08cfdcc33ba41e84dfa1e3d34148270f64c8cc10
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/build-support/cc-wrapper/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 91c0cd496b52..b7ad1b0ec73e 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -1057,6 +1057,6 @@ stdenvNoCC.mkDerivation {
     // {
       description = attrByPath [ "meta" "description" ] "System C compiler" cc_ + " (wrapper script)";
       priority = 10;
-      mainProgram = if name != "" then name else "${targetPrefix}${ccName}";
+      mainProgram = "${targetPrefix}${ccName}";
     };
 }
