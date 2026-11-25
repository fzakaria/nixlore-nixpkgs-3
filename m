From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.cattrs: fix tests with tomlkit 0.15.3
Date: Wed, 25 Nov 2026 22:44:07 +0000
Message-ID: <593327.patch.c1768fb16918@nixpkgs.nixlore.dev>
In-Reply-To: <593327@nixpkgs.nixlore.dev>
References: <593327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593327/commits/c1768fb16918a7fc86490de6bd6b517f4bc75302
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261125224407.CSqfKIU4oWwZAayUUpHcpIBu-g281st0v5gzBaDj2W4@z>

---
 pkgs/development/python-modules/cattrs/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/cattrs/default.nix b/pkgs/development/python-modules/cattrs/default.nix
index 255ea87bec76..fa189f2fa13f 100644
--- a/pkgs/development/python-modules/cattrs/default.nix
+++ b/pkgs/development/python-modules/cattrs/default.nix
@@ -4,6 +4,7 @@
   buildPythonPackage,
   cbor2,
   fetchFromGitHub,
+  fetchpatch,
   hatchling,
   hatch-vcs,
   hypothesis,
@@ -35,6 +36,15 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-i1C7TvtQhiEZPi4YELxPHkiz33nNw2rtgRTqs98PVlc=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "fix-string-enum-serialization-with-tomlkit-0.15.3.patch";
+      url = "https://github.com/python-attrs/cattrs/pull/843.patch";
+      excludes = [ "HISTORY.md" ];
+      hash = "sha256-PLSun+CdM0Rvla6HyXyVEmdygO3yaE2tSR/FAadifSs=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail "-l --benchmark-sort=fullname --benchmark-warmup=true --benchmark-warmup-iterations=5  --benchmark-group-by=fullname" ""
