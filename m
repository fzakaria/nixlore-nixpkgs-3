From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mercurialFull: don't check Python metadata
Date: Thu, 24 Dec 2026 18:29:12 +0000
Message-ID: <606992.patch.7308eecf6a26@nixpkgs.nixlore.dev>
In-Reply-To: <606992@nixpkgs.nixlore.dev>
References: <606992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606992/commits/7308eecf6a26cc92cb1c389f48d66b89a7ab8f7b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mercurial/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/me/mercurial/package.nix b/pkgs/by-name/me/mercurial/package.nix
index 3edc651aa7ed..6e10112cfa43 100644
--- a/pkgs/by-name/me/mercurial/package.nix
+++ b/pkgs/by-name/me/mercurial/package.nix
@@ -122,6 +122,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
         --zsh contrib/zsh_completion
     '';
 
+  # the pname suffix causes no package metadata to be found
+  dontCheckPythonMetadata = fullBuild;
+
   passthru = {
     inherit python; # pass it so that the same version can be used in hg2git
     # withExtensions takes a function which takes the python packages set and
