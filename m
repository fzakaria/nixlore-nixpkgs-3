From: "evujumenuk" <evujumenuk@mailinator.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] keybase: explain how to find the latest version...
Date: Fri, 04 Aug 2017 15:44:27 +0000
Message-ID: <27936.patch.2227d03d3e9a@nixpkgs.nixlore.dev>
In-Reply-To: <27936@nixpkgs.nixlore.dev>
References: <27936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27936/commits/2227d03d3e9a6bbe6d925b798943ca865deaabc9
X-GitHub-Login: locdtm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...'blessed' by upstream.
---
 pkgs/tools/security/keybase/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/security/keybase/default.nix b/pkgs/tools/security/keybase/default.nix
index e0b0d03d5e34..d0b87dd23ec7 100644
--- a/pkgs/tools/security/keybase/default.nix
+++ b/pkgs/tools/security/keybase/default.nix
@@ -2,6 +2,9 @@
 
 buildGoPackage rec {
   name = "keybase-${version}";
+  # The latest version 'blessed' by upstream can be extracted from:
+  #     https://aur.archlinux.org/packages/keybase-git/
+  # `version` partially reuses `pkgver`; `nix-prefetch-git` provides the date.
   version = "1.0.27-20170726114412.8169d66";
 
   goPackagePath = "github.com/keybase/client";
@@ -12,6 +15,7 @@ buildGoPackage rec {
   src = fetchFromGitHub {
     owner  = "keybase";
     repo   = "client";
+    # `pkgver` in the PKGBUILD provides the short hash.
     rev    = "8169d666e2a4d920da7025170baccde336fce11d";
     sha256 = "1nnfyvbmn6cy0g4dy0ayg17jblxkyck0097f7bbmwbnrplaj2w6h";
   };
