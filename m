From: "Daniel Woffinden" <daw@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/kbfs: fix keybase-redirector wrapper
Date: Mon, 14 Dec 2026 00:04:59 +0000
Message-ID: <602129.patch.8da808e09358@nixpkgs.nixlore.dev>
In-Reply-To: <602129@nixpkgs.nixlore.dev>
References: <602129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602129/commits/8da808e09358d63860a752c014267e5ee95ecc81
X-GitHub-Login: dwoffinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214000459.BWhCAZO5NouH4k9GcvUZ7SuLFFe7o7K9EHYk8FmdOCE@z>

- https://github.com/NixOS/nixpkgs/commit/22004f7e8febc6ae6553c44ecd8bf9da9ddc5260
 (June 2021) changed security.wrappers.<name>.setuid to default to false instead of true.
- https://github.com/NixOS/nixpkgs/commit/fedd7cd6901646cb7e2a94a148d300f7b632d7e0
 (Sept 2021) removed the owner = "root" and group = "root" defaults from security.wrappers.<name>;
 wrappers were updated across NixOS, keybase-redirector (gated behind enableRedirector = false, with no NixOS test) was missed.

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
