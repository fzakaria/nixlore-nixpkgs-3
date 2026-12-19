From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/18] linux/common-config: adjust reserved certificate space for secp384r1
Date: Sat, 19 Dec 2026 12:59:36 +0000
Message-ID: <604642.patch.357197b4dddc@nixpkgs.nixlore.dev>
In-Reply-To: <604642@nixpkgs.nixlore.dev>
References: <604642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604642/commits/357197b4dddc656e96e794b55544ac6420c2b1bb
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219125936.-aV8B_uOMB6EupggRbyYRQy05_FlDmy6V1yuMYCLwGE@z>

(cherry picked from commit 2093c270734459aaf87588e1bd6c0bd95da246d6)
---
 pkgs/os-specific/linux/kernel/common-config.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 3ef913b68ebb..f653fd024edf 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -847,11 +847,11 @@ let
       CRYPTO_ECDSA = yes;
       CRYPTO_MLDSA = whenAtLeast "7.0" yes;
 
-      # Reserve enough space for 12000 single‐module certificates.
+      # Reserve enough space for 10758 single‐module certificates.
       # Current `allmodconfig` builds produce in the region of ~7500 to
       # ~9000 in‐tree modules, so this should be sufficient margin.
       SYSTEM_EXTRA_CERTIFICATE = yes;
-      SYSTEM_EXTRA_CERTIFICATE_SIZE = freeform (toString (12000 * 260));
+      SYSTEM_EXTRA_CERTIFICATE_SIZE = freeform (toString (10758 * 290));
 
       SECONDARY_TRUSTED_KEYRING = yes;
       SYSTEM_BLACKLIST_KEYRING = yes;
