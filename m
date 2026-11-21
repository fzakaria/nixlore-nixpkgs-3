From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] nixos/movim: warn when both debug + verbose are on
Date: Sat, 21 Nov 2026 05:45:44 +0000
Message-ID: <591174.patch.4bb143ec0ac6@nixpkgs.nixlore.dev>
In-Reply-To: <591174@nixpkgs.nixlore.dev>
References: <591174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591174/commits/4bb143ec0ac6bf368f887e348cdef1201e260ffb
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121054544.L4PMeGgButRY2sLJvRhABmUBaYwQ4nhiUDSDiqRDcnE@z>

---
 nixos/modules/services/web-apps/movim.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
index 3e7af0bdf800..08a574b337d7 100644
--- a/nixos/modules/services/web-apps/movim.nix
+++ b/nixos/modules/services/web-apps/movim.nix
@@ -470,6 +470,10 @@ in
   };
 
   config = mkIf cfg.enable {
+    warnings = lib.optional (
+      cfg.verbose && cfg.debug
+    ) "Both verbose & debug options are on for the Movim service. Debug will take priority.";
+
     assertions = [
       (
         let
