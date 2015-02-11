From: "James Cook" <james.cook@utoronto.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tinc: Don't generate an ed25519 key if an RSA key is already present.
Date: Wed, 11 Feb 2015 04:44:10 +0000
Message-ID: <6297.patch.e2085d6f16f7@nixpkgs.nixlore.dev>
In-Reply-To: <6297@nixpkgs.nixlore.dev>
References: <6297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6297/commits/e2085d6f16f7ed60aeff90e580fdfa3c994a13b4
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/tinc.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/networking/tinc.nix b/nixos/modules/services/networking/tinc.nix
index f9ca796ea652..59605da1db75 100644
--- a/nixos/modules/services/networking/tinc.nix
+++ b/nixos/modules/services/networking/tinc.nix
@@ -135,11 +135,11 @@ in
           if type tinc >/dev/null 2>&1; then
             # Tinc 1.1+ uses the tinc helper application for key generation
 
-            # Prefer ED25519 keys (only in 1.1+)
-            [ -f "/etc/tinc/${network}/ed25519_key.priv" ] || tinc -n ${network} generate-ed25519-keys
-
-            # Otherwise use RSA keys
-            [ -f "/etc/tinc/${network}/rsa_key.priv" ] || tinc -n ${network} generate-rsa-keys 4096
+            # If no key file is present, generate a new ED25519 key
+            # (only in 1.1+).
+            [ -f "/etc/tinc/${network}/ed25519_key.priv" -o \
+              -o -f "/etc/tinc/${network}/rsa_key.priv" ] \
+            || tinc -n ${network} generate-ed25519-keys \
           else
             # Tinc 1.0 uses the tincd application
             [ -f "/etc/tinc/${network}/rsa_key.priv" ] || tincd -n ${network} -K 4096
