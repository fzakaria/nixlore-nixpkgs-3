From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.fluidasserts: disable because of dependency issues
Date: Sat, 22 Feb 2020 19:35:10 +0000
Message-ID: <80822.patch.c917d19877af@nixpkgs.nixlore.dev>
In-Reply-To: <80822@nixpkgs.nixlore.dev>
References: <80822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80822/commits/c917d19877af9331feb226fd4dbe5bc638495e5e
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Their version bounds are too restrictive on packages
that get bumped too often. Making this package broken
constantly.
---
 pkgs/development/python-modules/fluidasserts/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/fluidasserts/default.nix b/pkgs/development/python-modules/fluidasserts/default.nix
index f1f5397c0a82..af23429cfde0 100644
--- a/pkgs/development/python-modules/fluidasserts/default.nix
+++ b/pkgs/development/python-modules/fluidasserts/default.nix
@@ -171,5 +171,6 @@ buildPythonPackage rec {
     maintainers = with maintainers; [
       kamadorueda
     ];
+    broken = true; # dependency breadth is making this unmanagable
   };
 }
