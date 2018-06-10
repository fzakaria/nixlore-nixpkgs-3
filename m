From: "Matthew Robbetts" <mrobbetts@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update to use fetchFromGitHub.
Date: Sun, 10 Jun 2018 07:16:48 +0000
Message-ID: <41782.patch.0ea188d981ab@nixpkgs.nixlore.dev>
In-Reply-To: <41782@nixpkgs.nixlore.dev>
References: <41782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41782/commits/0ea188d981ab4a27358c1b6bf7da86d2e193c128
X-GitHub-Login: qolii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../os-specific/linux/kernel/linux-hardkernel-4.14.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/linux-hardkernel-4.14.nix b/pkgs/os-specific/linux/kernel/linux-hardkernel-4.14.nix
index 64b5ca909317..6855c5c5f903 100644
--- a/pkgs/os-specific/linux/kernel/linux-hardkernel-4.14.nix
+++ b/pkgs/os-specific/linux/kernel/linux-hardkernel-4.14.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildPackages, hostPlatform, fetchurl, perl, buildLinux, libelf, utillinux, ... } @ args:
+{ stdenv, buildPackages, hostPlatform, fetchFromGitHub, perl, buildLinux, libelf, utillinux, ... } @ args:
 
 buildLinux (args // rec {
   version = "4.14.47-139";
@@ -9,9 +9,11 @@ buildLinux (args // rec {
   # branchVersion needs to be x.y. 
   extraMeta.branch = "4.14";
 
-  src = fetchurl {
-    url = "https://github.com/hardkernel/linux/archive/${version}.tar.gz";
-    sha256 = "1n43a3rhpjq851qrn17r1dkibv6sqlmwxvl3hras4qr391x61y6n";
+  src = fetchFromGitHub {
+    owner = "hardkernel";
+    repo = "linux";
+    rev = version;
+    sha256 = "0jjgrmvi1h8zs8snnvghnjd422yfmn7jv9y1n7xikmfv4nvwqrkv";
   };
 
 } // (args.argsOverride or {}))
