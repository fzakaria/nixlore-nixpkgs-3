From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib/licenses: mark some as unfree
Date: Fri, 16 Nov 2018 16:58:07 +0000
Message-ID: <50464.patch.8fb1e5e16632@nixpkgs.nixlore.dev>
In-Reply-To: <50464@nixpkgs.nixlore.dev>
References: <50464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50464/commits/8fb1e5e1663243aa15eaa53dedf1bb5fb1098f0b
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AMD license agreement (currently unavailable at the given URL, but
included in tarball) disallows reverse-engineering, modification,
redistribution etc;

BSL licenses limit commercial production use.
---
 lib/licenses.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index e3803c098c72..ee84ea9d8623 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -47,6 +47,7 @@ lib.mapAttrs (n: v: v // { shortName = n; }) rec {
   amd = {
     fullName = "AMD License Agreement";
     url = http://developer.amd.com/amd-license-agreement/;
+    free = false;
   };
 
   apsl20 = spdx {
@@ -107,11 +108,13 @@ lib.mapAttrs (n: v: v // { shortName = n; }) rec {
   bsl10 = {
     fullName = "Business Source License 1.0";
     url = https://mariadb.com/bsl10;
+    free = false;
   };
 
   bsl11 = {
     fullName = "Business Source License 1.1";
     url = https://mariadb.com/bsl11;
+    free = false;
   };
 
   clArtistic = spdx {
