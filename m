From: "Victor SENE" <victor@sene.ovh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mautrix-telegram: creation database on start
Date: Wed, 24 Apr 2019 09:26:10 +0000
Message-ID: <60151.patch.ea3ec8f39e2b@nixpkgs.nixlore.dev>
In-Reply-To: <60151@nixpkgs.nixlore.dev>
References: <60151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60151/commits/ea3ec8f39e2bab30f02a3f5e9a9f60aaec4c2d6e
X-GitHub-Login: Vskilet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/mautrix-telegram.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/misc/mautrix-telegram.nix b/nixos/modules/services/misc/mautrix-telegram.nix
index d140221cfe3b..698f358809f8 100644
--- a/nixos/modules/services/misc/mautrix-telegram.nix
+++ b/nixos/modules/services/misc/mautrix-telegram.nix
@@ -42,6 +42,9 @@ in
       serviceConfig = {
         DynamicUser = true;
         StateDirectory = "mautrix-telegram";
+        preStart = ''
+          ${pkgs.mautrix-telegram.alembic}/bin/alembic -x config=${configFile}/config.yaml upgrade head
+        '';
         ExecStart = ''
           ${pkgs.mautrix-telegram}/bin/mautrix-telegram -c "${configFile}/config.yaml"
         '';
