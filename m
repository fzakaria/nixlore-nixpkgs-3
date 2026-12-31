From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] gocatcli: enable version check
Date: Thu, 31 Dec 2026 11:24:23 +0000
Message-ID: <609787.patch.593f1bcc1bce@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/593f1bcc1bce4781dd4bcec06c5577e04f019c0f
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112423.4rd4EI8nl2wgXLpKzDL24qb7l_OdbEAL3SpAGjFu8dE@z>

Signed-off-by: faukah <fau@faukah.com>
Change-Id: Ieafd63793eb96a69dce3b3ce0f0983796a6a6964
---
 pkgs/by-name/go/gocatcli/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/gocatcli/package.nix b/pkgs/by-name/go/gocatcli/package.nix
index 20722fd48008..24222154cfc2 100644
--- a/pkgs/by-name/go/gocatcli/package.nix
+++ b/pkgs/by-name/go/gocatcli/package.nix
@@ -30,9 +30,11 @@ buildGoModule (finalAttrs: {
       --zsh <($out/bin/gocatcli completion zsh)
   '';
 
-  nativeCheckInputs = [ versionCheckHook ];
   doCheck = true;
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
