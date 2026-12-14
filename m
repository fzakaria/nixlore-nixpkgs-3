From: "Daniel Woffinden" <daw@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/kbfs: fix keybase-redirector security wrapper
Date: Mon, 14 Dec 2026 00:04:59 +0000
Message-ID: <602129.patch.da5b0136e352@nixpkgs.nixlore.dev>
In-Reply-To: <602129@nixpkgs.nixlore.dev>
References: <602129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602129/commits/da5b0136e352e16296a26d45a04cf2cb5a88d46e
X-GitHub-Login: dwoffinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini 4 Carbon)
---
 nixos/modules/services/network-filesystems/kbfs.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/network-filesystems/kbfs.nix b/nixos/modules/services/network-filesystems/kbfs.nix
index 0d520a4dc599..fd66b0d4f584 100644
--- a/nixos/modules/services/network-filesystems/kbfs.nix
+++ b/nixos/modules/services/network-filesystems/kbfs.nix
@@ -97,7 +97,12 @@ in
       }
 
       (lib.mkIf cfg.enableRedirector {
-        security.wrappers."keybase-redirector".source = "${pkgs.kbfs}/bin/redirector";
+        security.wrappers."keybase-redirector" = {
+          setuid = true;
+          owner = "root";
+          group = "root";
+          source = "${pkgs.kbfs}/bin/redirector";
+        };
 
         systemd.tmpfiles.settings."10-kbfs"."/keybase".d = {
           user = "root";
