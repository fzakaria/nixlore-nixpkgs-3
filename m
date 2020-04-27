From: "Sebastien Bariteau" <bariteau@tehama.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix pversion vs version
Date: Mon, 27 Apr 2020 13:40:03 +0000
Message-ID: <86128.patch.fcc0dde6cc52@nixpkgs.nixlore.dev>
In-Reply-To: <86128@nixpkgs.nixlore.dev>
References: <86128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86128/commits/fcc0dde6cc5238f3df2c98ba292661be7d0b7a93
X-GitHub-Login: numkem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/tellico/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/tellico/default.nix b/pkgs/applications/misc/tellico/default.nix
index 86d19b26cd24..401f1f1d7188 100644
--- a/pkgs/applications/misc/tellico/default.nix
+++ b/pkgs/applications/misc/tellico/default.nix
@@ -23,10 +23,9 @@
 mkDerivation rec {
   name = "tellico";
   version = "3.3.0";
-  pversion = "3.3";
 
   src = fetchurl {
-    url = "https://tellico-project.org/files/tellico-${pversion}.tar.xz";
+    url = "https://tellico-project.org/files/tellico-${lib.versions.majorMinor version}.tar.xz";
     sha256 = "1digkpvzrsbv5znf1cgzs6zkmysfz6lzs12n12mrrpgkcdxc426y";
   };
 
