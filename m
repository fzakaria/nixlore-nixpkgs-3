From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/sysctl: document how to write interface names with dots
Date: Fri, 25 Dec 2026 22:50:02 +0000
Message-ID: <607426.patch.8b505a384268@nixpkgs.nixlore.dev>
In-Reply-To: <607426@nixpkgs.nixlore.dev>
References: <607426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607426/commits/8b505a38426856f5ac6aa178efe7974e2be7dd5a
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/sysctl.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/config/sysctl.nix b/nixos/modules/config/sysctl.nix
index 05f99aff70f4..7f7d87988831 100644
--- a/nixos/modules/config/sysctl.nix
+++ b/nixos/modules/config/sysctl.nix
@@ -58,6 +58,10 @@ in
         `vm.swappiness`).  The value of each
         parameter may be a string, integer, boolean, or null
         (signifying the option will not appear at all).
+
+        Dots inside a network interface name must be written as slashes.
+        For example, use `"net.ipv4.conf.eth0/100.forwarding"` for the
+        interface `eth0.100`. See {manpage}`sysctl.d(5)` for details.
       '';
 
     };
