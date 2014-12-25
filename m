From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sudo: preserve $MODULE_DIR
Date: Thu, 25 Dec 2014 10:37:41 +0000
Message-ID: <5466.patch.f5660c5eef44@nixpkgs.nixlore.dev>
In-Reply-To: <5466@nixpkgs.nixlore.dev>
References: <5466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5466/commits/f5660c5eef449ab91ff2420931efa2dc654affee
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this, "sudo modprobe foo" will try to work with modules in
/lib/modules (wrong) instead of
/run/current-system/kernel-modules/lib/modules (correct).
---
 nixos/modules/security/sudo.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/security/sudo.nix b/nixos/modules/security/sudo.nix
index d42a8c7f7d29..88c2a7c1075b 100644
--- a/nixos/modules/security/sudo.nix
+++ b/nixos/modules/security/sudo.nix
@@ -73,6 +73,9 @@ in
         # Keep SSH_AUTH_SOCK so that pam_ssh_agent_auth.so can do its magic.
         Defaults env_keep+=SSH_AUTH_SOCK
 
+        # Keep MODULE_DIR so modprobe doesn't forget where modules are.
+        Defaults env_keep+=MODULE_DIR
+
         # "root" is allowed to do anything.
         root        ALL=(ALL) SETENV: ALL
 
