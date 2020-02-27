From: "Xavier Zwirtz" <me@xavierzwirtz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] tortoisehg: override withPackages with binary path
Date: Thu, 27 Feb 2020 03:22:53 +0000
Message-ID: <81157.patch.fcb17de0197c@nixpkgs.nixlore.dev>
In-Reply-To: <81157@nixpkgs.nixlore.dev>
References: <81157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81157/commits/fcb17de0197c560a3bd5baa30359b91313d6f598
X-GitHub-Login: xavierzwirtz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/tortoisehg/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/tortoisehg/default.nix b/pkgs/applications/version-management/tortoisehg/default.nix
index 653db11ab5d3..99dbf4f9f505 100644
--- a/pkgs/applications/version-management/tortoisehg/default.nix
+++ b/pkgs/applications/version-management/tortoisehg/default.nix
@@ -17,7 +17,8 @@ let
     };
   });
 
-in python3Packages.buildPythonApplication {
+in 
+let self = python3Packages.buildPythonApplication {
     inherit (tortoisehgSrc.meta) name version;
     src = tortoisehgSrc;
 
@@ -49,4 +50,7 @@ in python3Packages.buildPythonApplication {
       platforms = lib.platforms.linux;
       maintainers = with lib.maintainers; [ danbst ];
     };
+};
+in self // {
+  withPackages = self.withPackages ["$out/bin/thg"];
 }
