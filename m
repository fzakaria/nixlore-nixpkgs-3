From: "Jairo Llopis" <jairo@moduon.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/openssh: default to post-quantum key exchange
Date: Mon, 14 Dec 2026 12:41:22 +0000
Message-ID: <602306.patch.53b7ee304ebd@nixpkgs.nixlore.dev>
In-Reply-To: <602306@nixpkgs.nixlore.dev>
References: <602306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602306/commits/53b7ee304ebd02d857fff919fd0ac12c0a706018
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Traffic captured today can be decrypted later by a quantum computer, so
the default key exchanges must all have a post-quantum component. Drop
the classical-only ones and keep the hybrid mlkem768x25519 and
sntrup761x25519 ones.

Assisted-by: Goose + Claude Sonnet 5.5
---
 nixos/doc/manual/release-notes/rl-2705.section.md |  6 ++++++
 nixos/modules/services/networking/ssh/sshd.nix    | 10 +++-------
 2 files changed, 9 insertions(+), 7 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 827c6945e3ca..09a6d6594b33 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -24,6 +24,12 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- [](#opt-services.openssh.settings.KexAlgorithms) allows only hybrid post-quantum key exchanges by default: `mlkem768x25519-sha256`, `sntrup761x25519-sha512` and `sntrup761x25519-sha512@openssh.com`. Clients older than OpenSSH 8.5 cannot connect. To allow classical key exchanges again, set:
+
+  ```nix
+  { services.openssh.settings.KexAlgorithms = null; }
+  ```
+
 - The `boot.loader.refind` module and the `refind` package have been removed because upstream rEFInd was unmaintained.
 
 - `bridge-utils` has been removed. Replace calls to the deprecated `brctl` command with `ip` and `bridge` from `iproute2`.
diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index fe8d1ecac28a..adfe56adde7e 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -599,9 +599,6 @@ in
                       "mlkem768x25519-sha256"
                       "sntrup761x25519-sha512"
                       "sntrup761x25519-sha512@openssh.com"
-                      "curve25519-sha256"
-                      "curve25519-sha256@libssh.org"
-                      "diffie-hellman-group-exchange-sha256"
                     ]
                   else
                     null;
@@ -611,9 +608,6 @@ in
                       "mlkem768x25519-sha256"
                       "sntrup761x25519-sha512"
                       "sntrup761x25519-sha512@openssh.com"
-                      "curve25519-sha256"
-                      "curve25519-sha256@libssh.org"
-                      "diffie-hellman-group-exchange-sha256"
                     ]
                   else
                     null;
@@ -621,7 +615,9 @@ in
                 description = ''
                   Allowed key exchange algorithms
 
-                  Defaults to a curated set of algorithms.
+                  Defaults to hybrid post-quantum algorithms only: `mlkem768x25519-sha256`
+                  and, for clients older than OpenSSH 9.9, `sntrup761x25519-sha512`.
+                  Classical-only key exchanges are not allowed.
                   Set enableRecommendedAlgorithms to false to use upstream's defaults.
                 '';
               };
