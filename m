From: "Tom McLaughlin" <pyro777@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add optional Jupyter kernelspec options from the spec
Date: Mon, 18 Feb 2019 07:50:51 +0000
Message-ID: <55989.patch.d48e167bfd1f@nixpkgs.nixlore.dev>
In-Reply-To: <55989@nixpkgs.nixlore.dev>
References: <55989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55989/commits/d48e167bfd1f76fcb2dd454534109db2bd6e1967
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jupyter/kernel.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/jupyter/kernel.nix b/pkgs/applications/editors/jupyter/kernel.nix
index cdb6b6212bd3..b59ab9f8a400 100644
--- a/pkgs/applications/editors/jupyter/kernel.nix
+++ b/pkgs/applications/editors/jupyter/kernel.nix
@@ -39,13 +39,17 @@ in
 
       ${concatStringsSep "\n" (mapAttrsToList (kernelName: kernel:
         let
-          config = builtins.toJSON {
+          config = builtins.toJSON ({
             display_name = if (kernel.displayName != "")
               then kernel.displayName
               else kernelName;
             argv = kernel.argv;
             language = kernel.language;
-          };
+          }
+          // optionalAttrs (kernel ? env) { env = kernel.env; }
+          // optionalAttrs (kernel ? interrupt_mode) { env = kernel.interrupt_mode; }
+          // optionalAttrs (kernel ? metadata) { env = kernel.metadata; }
+          );
           logo32 =
             if (kernel.logo32 != null)
             then "ln -s ${kernel.logo32} 'kernels/${kernelName}/logo-32x32.png';"
