From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] ruby-libvirt: add missing pkgconfig
Date: Mon, 29 May 2017 07:42:54 +0000
Message-ID: <26202.patch.90a804c50af3@nixpkgs.nixlore.dev>
In-Reply-To: <26202@nixpkgs.nixlore.dev>
References: <26202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26202/commits/90a804c50af327077e7a219a425e8536bb097e39
X-GitHub-Login: proteansec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ruby-modules/gem-config/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index 74ea4c823deb..ce0daf38dabc 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -198,7 +198,7 @@ in
   };
 
   ruby-libvirt = attrs: {
-    buildInputs = [ libvirt ];
+    buildInputs = [ libvirt pkgconfig ];
     buildFlags = [
       "--with-libvirt-include=${libvirt}/include"
       "--with-libvirt-lib=${libvirt}/lib"
