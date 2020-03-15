From: "Ryan Fitzsimon" <ryanfitzsimon@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ckb-next: Disable built-in updater
Date: Sun, 15 Mar 2020 02:08:25 +0000
Message-ID: <82625.patch.d3b885fa01ad@nixpkgs.nixlore.dev>
In-Reply-To: <82625@nixpkgs.nixlore.dev>
References: <82625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82625/commits/d3b885fa01ad591e09c69508ac14d18f302405b4
X-GitHub-Login: ryanfitzsimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ckb-next/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/ckb-next/default.nix b/pkgs/tools/misc/ckb-next/default.nix
index 738430f561bd..12c7f91f5abe 100644
--- a/pkgs/tools/misc/ckb-next/default.nix
+++ b/pkgs/tools/misc/ckb-next/default.nix
@@ -27,6 +27,7 @@ mkDerivation rec {
     "-DINSTALL_DIR_ANIMATIONS=libexec"
     "-DUDEV_RULE_DIRECTORY=lib/udev/rules.d"
     "-DFORCE_INIT_SYSTEM=systemd"
+    "-DDISABLE_UPDATER=1"
   ];
 
   patches = [
