From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] androidndkPkgs: fix cross evaluation with allowAliases disabled
Date: Tue, 22 Dec 2026 01:35:39 +0000
Message-ID: <605803.patch.dfcadd7a374f@nixpkgs.nixlore.dev>
In-Reply-To: <605803@nixpkgs.nixlore.dev>
References: <605803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605803/commits/dfcadd7a374f938dd0644bcf7ce57d67562fce8b
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Return an empty package set on unsupported platforms so splicing
can merge the package sets from each build stage.

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/development/androidndk-pkgs/androidndk-pkgs.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
index 9da3ae9d57a0..3b8964a0dcb6 100644
--- a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
+++ b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
@@ -87,8 +87,8 @@ let
 in
 
 if !config.allowAliases && (ndkBuildInfoFun null == null || ndkTargetInfoFun null == null) then
-  # Don't throw without aliases to not break CI.
-  null
+  # Cross compilation splices the NDK package sets from each build stage.
+  { }
 else
   lib.recurseIntoAttrs rec {
     # Misc tools
