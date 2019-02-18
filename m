From: "Tom McLaughlin" <pyro777@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Respond to review
Date: Mon, 18 Feb 2019 07:50:52 +0000
Message-ID: <55989.patch.fd393b3d97e9@nixpkgs.nixlore.dev>
In-Reply-To: <55989@nixpkgs.nixlore.dev>
References: <55989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55989/commits/fd393b3d97e95725ace8bcd0d3b173f5f66f3689
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jupyter/kernel.nix | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/editors/jupyter/kernel.nix b/pkgs/applications/editors/jupyter/kernel.nix
index b59ab9f8a400..05957b2492d3 100644
--- a/pkgs/applications/editors/jupyter/kernel.nix
+++ b/pkgs/applications/editors/jupyter/kernel.nix
@@ -37,18 +37,14 @@ in
     installPhase =  ''
       mkdir kernels
 
-      ${concatStringsSep "\n" (mapAttrsToList (kernelName: kernel:
+      ${concatStringsSep "\n" (mapAttrsToList (kernelName: unfilteredKernel:
         let
-          config = builtins.toJSON ({
-            display_name = if (kernel.displayName != "")
-              then kernel.displayName
-              else kernelName;
-            argv = kernel.argv;
-            language = kernel.language;
-          }
-          // optionalAttrs (kernel ? env) { env = kernel.env; }
-          // optionalAttrs (kernel ? interrupt_mode) { env = kernel.interrupt_mode; }
-          // optionalAttrs (kernel ? metadata) { env = kernel.metadata; }
+          allowedKernelKeys = ["argv" "displayName" "language" "interruptMode" "env" "metadata" "logo32" "logo64"];
+          kernel = traceVal (filterAttrs (n: v: (any (x: x == n) allowedKernelKeys)) unfilteredKernel);
+          config = builtins.toJSON (
+            kernel
+            // {display_name = if (kernel.displayName != "") then kernel.displayName else kernelName;}
+            // (optionalAttrs (kernel ? interruptMode) { interrupt_mode = kernel.interruptMode; })
           );
           logo32 =
             if (kernel.logo32 != null)
