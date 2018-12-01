From: "Brenton Horne" <brentonhorne77@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scilab-bin: adding bin/scilab symlink Should fix #51343, merely adding a scilab symlink within the bin/ directory, so that it can be detected by SageMath.
Date: Sat, 01 Dec 2018 22:01:41 +0000
Message-ID: <51346.patch.fe5d371e7547@nixpkgs.nixlore.dev>
In-Reply-To: <51346@nixpkgs.nixlore.dev>
References: <51346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51346/commits/fe5d371e75477881ba183df53b8b1ebdf4ede788
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/scilab-bin/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/science/math/scilab-bin/default.nix b/pkgs/applications/science/math/scilab-bin/default.nix
index 54b262fe5058..4b143ed8243c 100644
--- a/pkgs/applications/science/math/scilab-bin/default.nix
+++ b/pkgs/applications/science/math/scilab-bin/default.nix
@@ -63,6 +63,7 @@ stdenv.mkDerivation rec {
     cp -r . "$out/opt/scilab-${ver}/"
     mkdir "$out/bin"
     ln -s "$out/opt/scilab-${ver}/bin/scilab" "$out/bin/scilab-${ver}"
+    ln -s "$out/opt/scilab-${ver}/bin/scilab" "$out/bin/scilab"
     ln -s "scilab-${ver}" "$out/bin/scilab-${majorVer}"
   '';
 
