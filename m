From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linux-hardened: Adjust for Linux 4.17
Date: Tue, 10 Jul 2018 10:40:50 +0000
Message-ID: <43279.patch.ba00e916c133@nixpkgs.nixlore.dev>
In-Reply-To: <43279@nixpkgs.nixlore.dev>
References: <43279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43279/commits/ba00e916c133c6307c5be93d180a8a9c7e34c954
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4f3ba3b1f891c391f3a293564fe62a812b48766d)
---
 pkgs/os-specific/linux/kernel/hardened-config.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/hardened-config.nix b/pkgs/os-specific/linux/kernel/hardened-config.nix
index 3a82c00c5010..2ad274e76c23 100644
--- a/pkgs/os-specific/linux/kernel/hardened-config.nix
+++ b/pkgs/os-specific/linux/kernel/hardened-config.nix
@@ -55,6 +55,9 @@ ${optionalString (versionOlder version "4.11") ''
 # via the selinux=0 boot parameter.
 ${optionalString (versionAtLeast version "4.12") ''
   SECURITY_SELINUX_DISABLE n
+''}
+
+${optionalString ((versionAtLeast version "4.12") && (versionOlder version "4.17")) ''
   SECURITY_WRITABLE_HOOKS n
 ''}
 
