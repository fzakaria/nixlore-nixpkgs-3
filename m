From: =?utf-8?q?Dawid_Ci=C4=99=C5=BCarkiewicz?= <dpc@dpc.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome3: Allow disabling gnome-keyring
Date: Wed, 20 Jun 2018 06:56:58 +0000
Message-ID: <42293.patch.1903bfc07b30@nixpkgs.nixlore.dev>
In-Reply-To: <42293@nixpkgs.nixlore.dev>
References: <42293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42293/commits/1903bfc07b300685ad4f7da9553a396d964e835e
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gnome keyring sets `SSH_AUTH_SOCK` on start of gnome session. This
breaks a lot of internal Nix scripts. Also `gnome-keyring-daemon`
is generally problematic (eg. it doesn't support smartcards for gpg).

After this change it should be possible to disable gnome-keyring
explicitly while still using full gnome3 session.
---
 nixos/modules/services/x11/desktop-managers/gnome3.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.nix b/nixos/modules/services/x11/desktop-managers/gnome3.nix
index 27b62df7097c..3b1d8f4288c4 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome3.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome3.nix
@@ -100,7 +100,7 @@ in {
     services.gnome3.evolution-data-server.enable = true;
     services.gnome3.gnome-disks.enable = mkDefault true;
     services.gnome3.gnome-documents.enable = mkDefault true;
-    services.gnome3.gnome-keyring.enable = true;
+    services.gnome3.gnome-keyring.enable = mkDefault true;
     services.gnome3.gnome-online-accounts.enable = mkDefault true;
     services.gnome3.gnome-terminal-server.enable = mkDefault true;
     services.gnome3.gnome-user-share.enable = mkDefault true;
