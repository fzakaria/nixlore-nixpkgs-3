From: "Symphorien Gibol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] os-prober: use sha256 instead of md5
Date: Fri, 23 Dec 2016 22:45:26 +0000
Message-ID: <21385.patch.7c5aa58d678c@nixpkgs.nixlore.dev>
In-Reply-To: <21385@nixpkgs.nixlore.dev>
References: <21385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21385/commits/7c5aa58d678cb3ad4fdf718262c02fb22f23e8a1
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
