From: "Xavier Zwirtz" <me@xavierzwirtz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mercurial: override withPackages with binary path
Date: Thu, 27 Feb 2020 03:22:52 +0000
Message-ID: <81157.patch.da8e0020681d@nixpkgs.nixlore.dev>
In-Reply-To: <81157@nixpkgs.nixlore.dev>
References: <81157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81157/commits/da8e0020681d3acbb513179d6792ef9fb66e54bf
X-GitHub-Login: xavierzwirtz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/mercurial/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/mercurial/default.nix b/pkgs/applications/version-management/mercurial/default.nix
index 3edfe3994347..7bf36b0de8d7 100644
--- a/pkgs/applications/version-management/mercurial/default.nix
+++ b/pkgs/applications/version-management/mercurial/default.nix
@@ -6,7 +6,7 @@
 let
   inherit (python3Packages) docutils dulwich python;
 
-in python3Packages.buildPythonApplication rec {
+in let self = python3Packages.buildPythonApplication rec {
   pname = "mercurial";
   version = "5.3";
 
@@ -63,4 +63,7 @@ in python3Packages.buildPythonApplication rec {
     updateWalker = true;
     platforms = stdenv.lib.platforms.unix;
   };
-}
+};
+in self // {
+  withPackages = self.withPackages ["$out/bin/hg"];
+}
\ No newline at end of file
