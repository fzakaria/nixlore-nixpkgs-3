From: "Happy River" <happyriver93@runbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/29] nixos/mastodon: support passwords containing spaces
Date: Thu, 30 Jan 2020 05:17:23 +0000
Message-ID: <78810.patch.f35a8b854d30@nixpkgs.nixlore.dev>
In-Reply-To: <78810@nixpkgs.nixlore.dev>
References: <78810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78810/commits/f35a8b854d301342b79a2e3753dbbbd9be382f5d
X-GitHub-Login: happy-river
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/mastodon.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
index 8bed1b5ea45d..cb05cfb47a8d 100644
--- a/nixos/modules/services/web-apps/mastodon.nix
+++ b/nixos/modules/services/web-apps/mastodon.nix
@@ -335,8 +335,8 @@ in {
         OTP_SECRET=$(cat ${cfg.otpSecretFile})
         VAPID_PRIVATE_KEY=$(cat ${cfg.vapidPrivateKeyFile})
         VAPID_PUBLIC_KEY=$(cat ${cfg.vapidPublicKeyFile})
-        DB_PASS=$(cat ${cfg.database.passwordFile})
-        SMTP_PASSWORD=$(cat ${cfg.smtp.passwordFile})
+        DB_PASS="$(cat ${cfg.database.passwordFile})"
+        SMTP_PASSWORD="$(cat ${cfg.smtp.passwordFile})"
         EOF
       '';
       serviceConfig = {
