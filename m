From: "gnidorah" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux: BFQ Group Scheduling support
Date: Thu, 27 Jul 2017 12:15:15 +0000
Message-ID: <27684.patch.dc21f1ad65a8@nixpkgs.nixlore.dev>
In-Reply-To: <27684@nixpkgs.nixlore.dev>
References: <27684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27684/commits/dc21f1ad65a8c0bcaed70771de33c26f5586ad0e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/common-config.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index df18c60130df..c15839f7dfed 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -558,6 +558,7 @@ with stdenv.lib;
   ''}
 
   ${optionalString (versionAtLeast version "4.12") ''
+    BFQ_GROUP_IOSCHED y
     IOSCHED_BFQ m
     MQ_IOSCHED_KYBER y
   ''}
