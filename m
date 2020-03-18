From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cura: Re-enable OpenMP. Fixes #59901.
Date: Wed, 18 Mar 2020 02:04:45 +0000
Message-ID: <82820.patch.cd536ece3fb2@nixpkgs.nixlore.dev>
In-Reply-To: <82820@nixpkgs.nixlore.dev>
References: <82820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82820/commits/cd536ece3fb21e60f52a34f4a1cf7e7a39f798dd
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the newer openblas version mentioned around
https://github.com/NixOS/nixpkgs/issues/59901#issuecomment-599234731
this seems to work again.
---
 pkgs/applications/misc/cura/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/applications/misc/cura/default.nix b/pkgs/applications/misc/cura/default.nix
index d48efb1a1127..8d6bb1d42e81 100644
--- a/pkgs/applications/misc/cura/default.nix
+++ b/pkgs/applications/misc/cura/default.nix
@@ -29,11 +29,6 @@ mkDerivation rec {
     "-DCURA_VERSION=${version}"
   ];
 
-  makeWrapperArgs = [
-    # hacky workaround for https://github.com/NixOS/nixpkgs/issues/59901
-    "--set OMP_NUM_THREADS 1"
-  ];
-
   postPatch = ''
     sed -i 's,/python''${PYTHON_VERSION_MAJOR}/dist-packages,/python''${PYTHON_VERSION_MAJOR}.''${PYTHON_VERSION_MINOR}/site-packages,g' CMakeLists.txt
     sed -i 's, executable_name = .*, executable_name = "${curaengine}/bin/CuraEngine",' plugins/CuraEngineBackend/CuraEngineBackend.py
