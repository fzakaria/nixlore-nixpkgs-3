From: "Parnell Springmeyer" <parnell@digitalmentat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 71/78] Removing unused module option old-wrapperDir
Date: Fri, 01 Jul 2016 19:36:53 +0000
Message-ID: <16654.patch.ba499e3aa04d@nixpkgs.nixlore.dev>
In-Reply-To: <16654@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654/commits/ba499e3aa04dccd5e99676731055bf3c3a34b249
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/wrappers/default.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
index e51103981e6f..8c4353fdd96b 100644
--- a/nixos/modules/security/wrappers/default.nix
+++ b/nixos/modules/security/wrappers/default.nix
@@ -131,16 +131,6 @@ in
       '';
     };
 
-    security.old-wrapperDir = lib.mkOption {
-      type        = lib.types.path;
-      default     = "/var/setuid-wrappers";
-      internal    = true;
-      description = ''
-        This option defines the path to the wrapper programs. It
-        should not be overriden.
-      '';
-    };
-
     security.wrapperDir = lib.mkOption {
       type        = lib.types.path;
       default     = "/run/wrappers/bin";
