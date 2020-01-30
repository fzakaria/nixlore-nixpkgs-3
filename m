From: "Happy River" <happyriver93@runbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/29] nixos/mastodon: wrap base64-encoded secrets in quotes
Date: Thu, 30 Jan 2020 05:17:41 +0000
Message-ID: <78810.patch.7c9fe3f08575@nixpkgs.nixlore.dev>
In-Reply-To: <78810@nixpkgs.nixlore.dev>
References: <78810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78810/commits/7c9fe3f08575b8e24e4937aa2badf54d9ed1d9b9
X-GitHub-Login: happy-river
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/mastodon.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
index 31b4b04d2cbc..4a36c3cb2d20 100644
--- a/nixos/modules/services/web-apps/mastodon.nix
+++ b/nixos/modules/services/web-apps/mastodon.nix
@@ -357,10 +357,10 @@ in {
         fi
 
         cat > /var/lib/mastodon/.secrets_env <<EOF
-        SECRET_KEY_BASE=$(cat ${cfg.secretKeyBaseFile})
-        OTP_SECRET=$(cat ${cfg.otpSecretFile})
-        VAPID_PRIVATE_KEY=$(cat ${cfg.vapidPrivateKeyFile})
-        VAPID_PUBLIC_KEY=$(cat ${cfg.vapidPublicKeyFile})
+        SECRET_KEY_BASE="$(cat ${cfg.secretKeyBaseFile})"
+        OTP_SECRET="$(cat ${cfg.otpSecretFile})"
+        VAPID_PRIVATE_KEY="$(cat ${cfg.vapidPrivateKeyFile})"
+        VAPID_PUBLIC_KEY="$(cat ${cfg.vapidPublicKeyFile})"
         DB_PASS="$(cat ${cfg.database.passwordFile})"
       '' + (if cfg.smtp.authenticate then ''
         SMTP_PASSWORD="$(cat ${cfg.smtp.passwordFile})"
