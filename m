From: "Ronny Pfannschmidt" <opensource@ronnypfannschmidt.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] fechPypi: style fix
Date: Sun, 29 Jan 2017 11:31:49 +0000
Message-ID: <22257.patch.8da067eb584e@nixpkgs.nixlore.dev>
In-Reply-To: <22257@nixpkgs.nixlore.dev>
References: <22257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22257/commits/8da067eb584ea9011f382fa1597c0a2de2154f8a
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 065b6db0ea63..ed36cfcd7f74 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -42,11 +42,7 @@ let
 
   mkurls = ({name, kind, ext}:
     let
-      drvs = map builtins.parseDrvName
-        [
-          name
-          (toLower name)
-        ];
+      drvs = map builtins.parseDrvName [ name (toLower name) ];
     in map ({name, version}: "mirror://pypiio/${kind}/${_firstChar name}/${name}/${name}-${version}${ext}") drvs
   );
 
