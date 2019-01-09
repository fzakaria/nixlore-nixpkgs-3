From: "Ding Xiang Fei" <dingxiangfei2009@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/33] escape dollar sign ($) in password for systemd
Date: Wed, 09 Jan 2019 07:45:29 +0000
Message-ID: <53691.patch.f2c3e44c19ac@nixpkgs.nixlore.dev>
In-Reply-To: <53691@nixpkgs.nixlore.dev>
References: <53691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53691/commits/f2c3e44c19ac53f8ce0133fa688bfc7d0f187bda
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/continuous-integration/concourse/web.nix      | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/continuous-integration/concourse/web.nix b/nixos/modules/services/continuous-integration/concourse/web.nix
index 6f2e304702d1..a91d29fc1451 100644
--- a/nixos/modules/services/continuous-integration/concourse/web.nix
+++ b/nixos/modules/services/continuous-integration/concourse/web.nix
@@ -215,7 +215,12 @@ in
         else
           [ "--postgres-socket" cfg.postgres-socket ]
       )
-      ++ optionals (!isNull cfg.postgres-password) [ "--postgres-password" cfg.postgres-password ];
+      ++ optionals
+        (!isNull cfg.postgres-password)
+        [
+          "--postgres-password"
+          (replaceChars ["$"] ["$$"] cfg.postgres-password)
+        ];
     args = concatStringsSep " " (map escapeShellArgs [regularArgs extraArgs extraFlags]);
   in
     mkIf cfg.enable {
