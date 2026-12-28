From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] mumps: 5.9.1 -> 5.9.2
Date: Mon, 28 Dec 2026 14:40:29 +0000
Message-ID: <608518.patch.ab6b22f2e9b2@nixpkgs.nixlore.dev>
In-Reply-To: <608518@nixpkgs.nixlore.dev>
References: <608518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608518/commits/ab6b22f2e9b2ab7301e186565b6fc4957ece7a75
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228144029.k8nyeh6DcUzB9-oj59pUnWdfWndzoUejQ4j5XUAt-GE@z>

Changelog: https://mumps-solver.org/index.php?page=dwnld#cl
---
 pkgs/by-name/mu/mumps/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/mumps/package.nix b/pkgs/by-name/mu/mumps/package.nix
index 39444a44a5fe..57da88e6b229 100644
--- a/pkgs/by-name/mu/mumps/package.nix
+++ b/pkgs/by-name/mu/mumps/package.nix
@@ -49,14 +49,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "mumps";
-  version = "5.9.1";
+  version = "5.9.2";
 
   __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchzip {
     url = "https://mumps-solver.org/MUMPS_${finalAttrs.version}.tar.gz";
-    hash = "sha256-DHuOlExYaksyW9UU23ddz8Jbit7nIkMRaHsBmBE+Py8=";
+    hash = "sha256-I8aq0YzIxs+XZKnK+IpZ0Pwzw0rJx6Z2LlpBMQI3+YQ=";
   };
 
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
