From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] bleachbit: drop unnecessary wrapPython input
Date: Fri, 22 Mar 2019 22:35:34 +0000
Message-ID: <58152.patch.575df3a129dc@nixpkgs.nixlore.dev>
In-Reply-To: <58152@nixpkgs.nixlore.dev>
References: <58152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58152/commits/575df3a129dc880ea94a85d44c67ec49568927df
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per reviewer feedback, thanks!
---
 pkgs/applications/misc/bleachbit/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/misc/bleachbit/default.nix b/pkgs/applications/misc/bleachbit/default.nix
index b2348bbf7525..42bdb078a3d8 100644
--- a/pkgs/applications/misc/bleachbit/default.nix
+++ b/pkgs/applications/misc/bleachbit/default.nix
@@ -9,7 +9,6 @@ pythonPackages.buildPythonApplication rec {
   };
 
   nativeBuildInputs = [ gettext ];
-  buildInputs = [  pythonPackages.wrapPython ];
 
   # Patch the many hardcoded uses of /usr/share/ and /usr/bin
   postPatch = ''
