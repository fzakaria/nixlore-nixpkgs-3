From: "Aristid Breitkreuz" <aristidb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] make nixos.stateVersion mandatory
Date: Tue, 23 Jul 2019 20:12:55 +0000
Message-ID: <65314.patch.5b5e4d4e687a@nixpkgs.nixlore.dev>
In-Reply-To: <65314@nixpkgs.nixlore.dev>
References: <65314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65314/commits/5b5e4d4e687ad87d460317b1dfbdb51eb6a5f26a
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/version.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix
index 3ae60cb79160..2e4a176f037a 100644
--- a/nixos/modules/misc/version.nix
+++ b/nixos/modules/misc/version.nix
@@ -49,7 +49,9 @@ in
 
     stateVersion = mkOption {
       type = types.str;
-      default = cfg.release;
+      # Deliberately no default, as automatically upgrading the stateVersion can
+      # lead systems to stop working.
+      example = cfg.release;
       description = ''
         Every once in a while, a new NixOS release may change
         configuration defaults in a way incompatible with stateful
