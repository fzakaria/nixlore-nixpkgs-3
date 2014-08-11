From: "Boris Sukholitko" <boriss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Enable CONFIG_CHECKPOINT_RESTORE
Date: Mon, 11 Aug 2014 18:57:25 +0000
Message-ID: <3545.patch.12f05e5c05c1@nixpkgs.nixlore.dev>
In-Reply-To: <3545@nixpkgs.nixlore.dev>
References: <3545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3545/commits/12f05e5c05c13904a697c2fb8736cb16c1ce4c40
X-GitHub-Login: bosu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is needed for criu package to work.
---
 pkgs/os-specific/linux/kernel/common-config.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index a4b2c221b81a..42f4f740b1e6 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -184,6 +184,8 @@ with stdenv.lib;
   ''}
   ${optionalString (versionAtLeast version "3.12") ''
     USER_NS y # Support for user namespaces
+    EXPERT y
+    CHECKPOINT_RESTORE y
   ''}
 
   # AppArmor support
