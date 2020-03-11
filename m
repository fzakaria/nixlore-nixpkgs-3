From: "Murray Campbell" <murray@sonology.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blender: use PYTHONPATH (#82337)
Date: Wed, 11 Mar 2020 20:21:38 +0000
Message-ID: <82341.patch.719684540f81@nixpkgs.nixlore.dev>
In-Reply-To: <82341@nixpkgs.nixlore.dev>
References: <82341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82341/commits/719684540f81a001758c8a694f7dc12d690a0c9e
X-GitHub-Login: amurrayc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See [blender patch](https://developer.blender.org/D6598)
---
 pkgs/applications/misc/blender/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
index 75f5b8302e6f..f55e46a6dc7a 100644
--- a/pkgs/applications/misc/blender/default.nix
+++ b/pkgs/applications/misc/blender/default.nix
@@ -122,7 +122,8 @@ stdenv.mkDerivation rec {
   # --python-expr is used to workaround https://developer.blender.org/T74304
   postInstall = ''
     wrapProgram $blenderExecutable \
-      --add-flags '--python-expr "import sys; sys.path.append(\"${python3Packages.numpy}/${python.sitePackages}\")"'
+      --prefix PYTHONPATH : ${python3Packages.numpy}/${python.sitePackages} \
+      --add-flags '--python-use-system-env'
   '';
 
   # Set RUNPATH so that libcuda and libnvrtc in /run/opengl-driver(-32)/lib can be
