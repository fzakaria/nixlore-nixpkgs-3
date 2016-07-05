From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fontconfig-ultimate: fix wqy-zenhei-sharp priority
Date: Tue, 05 Jul 2016 15:13:57 +0000
Message-ID: <16730.patch.1723c011d1c9@nixpkgs.nixlore.dev>
In-Reply-To: <16730@nixpkgs.nixlore.dev>
References: <16730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16730/commits/1723c011d1c92804a27724230905ad90949247d7
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/fontconfig-ultimate/confd.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/fontconfig-ultimate/confd.nix b/pkgs/development/libraries/fontconfig-ultimate/confd.nix
index 160fef5f07e5..31679aa08064 100644
--- a/pkgs/development/libraries/fontconfig-ultimate/confd.nix
+++ b/pkgs/development/libraries/fontconfig-ultimate/confd.nix
@@ -32,6 +32,9 @@ stdenv.mkDerivation {
 
     cp fontconfig_patches/fonts-settings/*.conf $out/etc/fonts/conf.d
 
+    # fix font priority issue https://github.com/bohoomil/fontconfig-ultimate/issues/173
+    mv $out/etc/fonts/conf.d/{43,60}-wqy-zenhei-sharp.conf
+
     mkdir -p $out/etc/fonts/presets/{combi,free,ms}
     cp fontconfig_patches/combi/*.conf $out/etc/fonts/presets/combi
     cp fontconfig_patches/free/*.conf $out/etc/fonts/presets/free
