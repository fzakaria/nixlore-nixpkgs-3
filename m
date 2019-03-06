From: "Alexander Kahl" <ak@sodosopa.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] semodule-utils: 2.7 -> 2.8
Date: Wed, 06 Mar 2019 15:02:44 +0000
Message-ID: <56963.patch.cda4ab697eee@nixpkgs.nixlore.dev>
In-Reply-To: <56963@nixpkgs.nixlore.dev>
References: <56963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56963/commits/cda4ab697eeebedd23c2241a07660ec934cf2c21
X-GitHub-Login: outergod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/semodule-utils/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/semodule-utils/default.nix b/pkgs/os-specific/linux/semodule-utils/default.nix
index 10ba1a3c7d07..50ae98b80d24 100644
--- a/pkgs/os-specific/linux/semodule-utils/default.nix
+++ b/pkgs/os-specific/linux/semodule-utils/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   name = "semodule-utils-${version}";
-  version = "2.7";
+  version = "2.8";
 
   inherit (libsepol) se_release se_url;
 
   src = fetchurl {
     url = "${se_url}/${se_release}/${name}.tar.gz";
-    sha256 = "1fl60x4w8rn5bcwy68sy48aydwsn1a17d48slni4sfx4c8rqpjch";
+    sha256 = "1pya3i6ggpl9hzfjhy74n4c91yqyzr6spkj3n5078qqc0w9rrxa4";
   };
 
   buildInputs = [ libsepol ];
@@ -21,7 +21,6 @@ stdenv.mkDerivation rec {
   meta = with stdenv.lib; {
     description = "SELinux policy core utilities (packaging additions)";
     license = licenses.gpl2;
-    inherit (libsepol.meta) homepage platforms;
-    maintainers = [ maintainers.e-user ];
+    inherit (libsepol.meta) homepage platforms maintainers;
   };
 }
