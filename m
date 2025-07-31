From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] Update nixos/modules/services/security/fail2ban-dashboard.nix
Date: Thu, 31 Jul 2025 08:49:39 +0000
Message-ID: <429780.patch.702ef9bc7cec@nixpkgs.nixlore.dev>
In-Reply-To: <429780@nixpkgs.nixlore.dev>
References: <429780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429780/commits/702ef9bc7cecb38d1d6b3364266104d43b4e4a99
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: h7x4 <h7x4@nani.wtf>
---
 nixos/modules/services/security/fail2ban-dashboard.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/security/fail2ban-dashboard.nix b/nixos/modules/services/security/fail2ban-dashboard.nix
index e8714f575e23..668be35f8e88 100644
--- a/nixos/modules/services/security/fail2ban-dashboard.nix
+++ b/nixos/modules/services/security/fail2ban-dashboard.nix
@@ -119,6 +119,9 @@ in
         UMask = "0077";
         CacheDirectory = "fail2ban-dashboard";
         CacheDirectoryMode = "0700";
+        RuntimeDirectory = "fail2ban-dashboard";
+        RuntimeDirectoryMode = "0700";
+        WorkingDirectory = "/run/fail2ban-dashboard";
 
         LockPersonality = true;
         MemoryDenyWriteExecute = true;
