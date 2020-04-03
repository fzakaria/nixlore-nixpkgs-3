From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/20] service: peertube: Fix default package setting
Date: Fri, 03 Apr 2020 13:52:47 +0000
Message-ID: <84189.patch.a8fd5086506f@nixpkgs.nixlore.dev>
In-Reply-To: <84189@nixpkgs.nixlore.dev>
References: <84189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84189/commits/a8fd5086506f8d6fcf99ae38b3b84fbd5f35e4a2
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
Suggested-by: samlich <nixos@samli.ch>
---
 nixos/modules/services/web-apps/peertube/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/peertube/default.nix b/nixos/modules/services/web-apps/peertube/default.nix
index 744713efb5e6..276e36cf7d2c 100644
--- a/nixos/modules/services/web-apps/peertube/default.nix
+++ b/nixos/modules/services/web-apps/peertube/default.nix
@@ -48,7 +48,7 @@ in
 
     package = lib.mkOption {
       type = lib.types.package;
-      default = pkgs.webapps.peertube;
+      default = pkgs.peertube;
       description = ''
         Peertube package to use.
       '';
