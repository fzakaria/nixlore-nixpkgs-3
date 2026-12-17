From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux/common-config: adjust reserved certificate space for secp384r1
Date: Thu, 17 Dec 2026 01:39:55 +0000
Message-ID: <603475.patch.2093c2707344@nixpkgs.nixlore.dev>
In-Reply-To: <603475@nixpkgs.nixlore.dev>
References: <603475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603475/commits/2093c270734459aaf87588e1bd6c0bd95da246d6
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217013955.zglj852962IslOVoG8RUVPUji7Q7Bi0IOvDBXfT4yzk@z>

---
 pkgs/os-specific/linux/kernel/common-config.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 78e819501280..effc31889349 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -854,11 +854,11 @@ let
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
