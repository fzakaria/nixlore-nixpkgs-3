From: "jakobrs" <jakobrs100@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv/check-meta: Advertise the NIXPKGS_ALLOW_* environment variables
Date: Sat, 07 Mar 2020 16:49:15 +0000
Message-ID: <81990.patch.508fcae712dc@nixpkgs.nixlore.dev>
In-Reply-To: <81990@nixpkgs.nixlore.dev>
References: <81990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81990/commits/508fcae712dc450df51009c04ea3c26e926573bc
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Advertises the relevant NIXPKGS_ALLOW_* environment variable in the
error message that is presented whenever someone tries to build a
broken, unfree, or insecure package, or tries to build a package on an
unsupported system.
---
 pkgs/stdenv/generic/check-meta.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 21ae809a2225..a95e19d71909 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -80,15 +80,15 @@ let
   pos_str = meta: meta.position or "«unknown-file»";
 
   remediation = {
-    unfree = remediate_whitelist "Unfree";
-    broken = remediate_whitelist "Broken";
-    unsupported = remediate_whitelist "UnsupportedSystem";
+    unfree = remediate_whitelist "Unfree" "UNFREE";
+    broken = remediate_whitelist "Broken" "BROKEN";
+    unsupported = remediate_whitelist "UnsupportedSystem" "UNSUPPORTED_SYSTEM";
     blacklisted = x: "";
     insecure = remediate_insecure;
     broken-outputs = remediateOutputsToInstall;
     unknown-meta = x: "";
   };
-  remediate_whitelist = allow_attr: attrs:
+  remediate_whitelist = allow_attr: allow_env_var: attrs:
     ''
       a) For `nixos-rebuild` you can set
         { nixpkgs.config.allow${allow_attr} = true; }
@@ -96,7 +96,7 @@ let
 
       b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allow${allow_attr} = true; }
-      to ~/.config/nixpkgs/config.nix.
+      to ~/.config/nixpkgs/config.nix, or you can set the NIXPKGS_ALLOW_${allow_env_var} environment variable.
     '';
 
   remediate_insecure = attrs:
@@ -128,6 +128,8 @@ let
                ];
              }
 
+           or you can set the NIXPKGS_ALLOW_INSECURE environment variable.
+
       '';
 
   remediateOutputsToInstall = attrs: let
