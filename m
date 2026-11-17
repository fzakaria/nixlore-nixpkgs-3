From: "Twan" <1204923+tcoenraad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Apply batched suggestions from code review
Date: Tue, 17 Nov 2026 08:06:40 +0000
Message-ID: <589381.patch.eb133ba50260@nixpkgs.nixlore.dev>
In-Reply-To: <589381@nixpkgs.nixlore.dev>
References: <589381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589381/commits/eb133ba5026090cee3a167280e972a743e99653e
X-GitHub-Login: tcoenraad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261117080640.G20_5Hj3mRtaorvVrKLWdJfgDOkGIwhpuxXQwjX7H5M@z>

Co-authored-by: Francesco <francesco@zanini.me>
---
 pkgs/by-name/pg/pgbackrest/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/pg/pgbackrest/package.nix b/pkgs/by-name/pg/pgbackrest/package.nix
index b348cbd8190e..64d92d08addd 100644
--- a/pkgs/by-name/pg/pgbackrest/package.nix
+++ b/pkgs/by-name/pg/pgbackrest/package.nix
@@ -37,9 +37,6 @@ stdenv.mkDerivation (finalAttrs: {
   # depend_files, so keep the build directory outside the source tree.
   mesonBuildDir = "../build";
 
-  # build/build.py is executed directly by meson custom commands and starts
-  # with #!/usr/bin/env python3; the Linux sandbox has no /usr/bin/env, so
-  # rewrite the shebang to the build-time python3.
   postPatch = ''
     patchShebangs --build build/build.py
   '';
@@ -65,8 +62,6 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ systemdLibs ];
 
-  # libsystemd (sd_notify) is only available on Linux; the nixpkgs meson hook
-  # enables auto features by default, so disable the lookup elsewhere.
   mesonFlags = lib.optionals (!stdenv.hostPlatform.isLinux) [ "-Dlibsystemd=disabled" ];
 
   passthru.tests = nixosTests.pgbackrest;
