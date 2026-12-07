From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/h2o: use recommended key exchange when opted into
Date: Mon, 07 Dec 2026 05:46:06 +0000
Message-ID: <598618.patch.a1d0f45c90aa@nixpkgs.nixlore.dev>
In-Reply-To: <598618@nixpkgs.nixlore.dev>
References: <598618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598618/commits/a1d0f45c90aa93696a365df01abcf0a5c81d0c7f
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In wake of the post-quantum craze, I found that this key is provided but
not used byt the TLS recommendations
---
 nixos/modules/services/web-servers/h2o/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/services/web-servers/h2o/default.nix b/nixos/modules/services/web-servers/h2o/default.nix
index 7040ffe8cdc8..58688e33b373 100644
--- a/nixos/modules/services/web-servers/h2o/default.nix
+++ b/nixos/modules/services/web-servers/h2o/default.nix
@@ -180,6 +180,13 @@ let
                       min-version = builtins.head recs.tls_versions;
                       cipher-preference = "server";
                       "cipher-suite-tls1.3" = recs.ciphersuites;
+                      "key-exchange-tls1.3" =
+                        let
+                          # some keys in the guidelines don’t match names used
+                          # by the OpenSSL + H2O combo
+                          rename = crv: if crv == "prime256v1" then "secp256r1" else crv;
+                        in
+                        map rename recs.tls_curves;
                     }
                     // lib.optionalAttrs (recs.ciphers.openssl != [ ]) {
                       cipher-suite = lib.concatStringsSep ":" recs.ciphers.openssl;
