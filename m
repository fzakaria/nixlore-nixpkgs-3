From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: don't generate sshd keys with DSA or ECDSA algorithms by default
Date: Fri, 22 May 2015 11:59:21 +0000
Message-ID: <7939.patch.07ac4f075b27@nixpkgs.nixlore.dev>
In-Reply-To: <7939@nixpkgs.nixlore.dev>
References: <7939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7939/commits/07ac4f075b27b4911833116b80a422649497c98f
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some people doubt that DSA and ECDSA keys offer good security and thus
recommend using ED25519 or RSA keys instead, so we make those algorithms our
default choices. Note that NixOS users can still choose whatever algorithms and
key sizes they please; these are just the defaults.

Further details can be found at:

  https://stribika.github.io/2015/01/04/secure-secure-shell.html

This patch resolves https://github.com/NixOS/nixpkgs/issues/5809.
---
 nixos/modules/services/networking/ssh/sshd.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index 6cc86b4e4b5a..6f5107a3b8d9 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -184,16 +184,8 @@ in
       hostKeys = mkOption {
         type = types.listOf types.attrs;
         default =
-          [ { path = "/etc/ssh/ssh_host_dsa_key";
-              type = "dsa";
-            }
-            { path = "/etc/ssh/ssh_host_ecdsa_key";
-              type = "ecdsa";
-              bits = 521;
-            }
-            { path = "/etc/ssh/ssh_host_ed25519_key";
-              type = "ed25519";
-            }
+          [ { type = "rsa"; bits = 4096; path = "/etc/ssh/ssh_host_rsa_key"; }
+            { type = "ed25519"; path = "/etc/ssh/ssh_host_ed25519_key"; }
           ];
         description = ''
           NixOS can automatically generate SSH host keys.  This option
