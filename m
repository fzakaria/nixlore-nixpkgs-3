From: "Symphorien Gibol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] os-prober: use sha256 instead of md5
Date: Sun, 25 Dec 2016 12:56:07 +0000
Message-ID: <21409.patch.60bca6374027@nixpkgs.nixlore.dev>
In-Reply-To: <21409@nixpkgs.nixlore.dev>
References: <21409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21409/commits/60bca6374027f6610524dc3353757f32ac843f19
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/os-prober/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/os-prober/default.nix b/pkgs/tools/misc/os-prober/default.nix
index 583064d58b9e..8d2f15734c54 100644
--- a/pkgs/tools/misc/os-prober/default.nix
+++ b/pkgs/tools/misc/os-prober/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
   name = "os-prober-${version}";
   src = fetchurl {
     url = "mirror://debian/pool/main/o/os-prober/os-prober_${version}.tar.xz";
-    md5 = "a7e833555f54387a4798ffea8c2bf0d4";
+    sha256 = "c4a7661a52edae722f7e6bacb3f107cf7086cbe768275fadf5398d04360bfc84";
   };
 
   buildInputs = [ makeWrapper ];
