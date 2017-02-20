From: "Philipp Hausmann" <ph_git@314.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] cloud-init: Disable broken hostname functionality by default
Date: Mon, 20 Feb 2017 20:28:52 +0000
Message-ID: <23024.patch.59ca1f6486c2@nixpkgs.nixlore.dev>
In-Reply-To: <23024@nixpkgs.nixlore.dev>
References: <23024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23024/commits/59ca1f6486c21b0e0150942a2206b7a833682613
X-GitHub-Login: phile314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/system/cloud-init.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/services/system/cloud-init.nix b/nixos/modules/services/system/cloud-init.nix
index 27c382d6890e..d513e44dcfba 100644
--- a/nixos/modules/services/system/cloud-init.nix
+++ b/nixos/modules/services/system/cloud-init.nix
@@ -47,8 +47,6 @@ in
            - write-files
            - growpart
            - resizefs
-           - set_hostname
-           - update_hostname
            - update_etc_hosts
            - ca-certs
            - rsyslog
