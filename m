From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qutebrowser: 1.1.1 -> 1.1.2
Date: Fri, 09 Mar 2018 18:06:48 +0000
Message-ID: <36679.patch.03a4c5139846@nixpkgs.nixlore.dev>
In-Reply-To: <36679@nixpkgs.nixlore.dev>
References: <36679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36679/commits/03a4c5139846328baa4b1debcfed67deea7aeeb3
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Semi-automatic update. These checks were done:

- built on NixOS
- ran `/nix/store/sfhq3qa79iwlwifd5pfnsy4n03cwnn88-qutebrowser-1.1.2/bin/qutebrowser -h` got 0 exit code
- ran `/nix/store/sfhq3qa79iwlwifd5pfnsy4n03cwnn88-qutebrowser-1.1.2/bin/qutebrowser --help` got 0 exit code
- ran `/nix/store/sfhq3qa79iwlwifd5pfnsy4n03cwnn88-qutebrowser-1.1.2/bin/..qutebrowser-wrapped-wrapped -h` got 0 exit code
- ran `/nix/store/sfhq3qa79iwlwifd5pfnsy4n03cwnn88-qutebrowser-1.1.2/bin/..qutebrowser-wrapped-wrapped --help` got 0 exit code
- ran `/nix/store/sfhq3qa79iwlwifd5pfnsy4n03cwnn88-qutebrowser-1.1.2/bin/.qutebrowser-wrapped -h` got 0 exit code
- ran `/nix/store/sfhq3qa79iwlwifd5pfnsy4n03cwnn88-qutebrowser-1.1.2/bin/.qutebrowser-wrapped --help` got 0 exit code
- found 1.1.2 with grep in /nix/store/sfhq3qa79iwlwifd5pfnsy4n03cwnn88-qutebrowser-1.1.2
- found 1.1.2 in filename of file in /nix/store/sfhq3qa79iwlwifd5pfnsy4n03cwnn88-qutebrowser-1.1.2
---
 pkgs/applications/networking/browsers/qutebrowser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
index 2f9170eff87b..a8ed82e6c763 100644
--- a/pkgs/applications/networking/browsers/qutebrowser/default.nix
+++ b/pkgs/applications/networking/browsers/qutebrowser/default.nix
@@ -29,13 +29,13 @@ let
 in python3Packages.buildPythonApplication rec {
   name = "qutebrowser-${version}${versionPostfix}";
   namePrefix = "";
-  version = "1.1.1";
+  version = "1.1.2";
   versionPostfix = "";
 
   # the release tarballs are different from the git checkout!
   src = fetchurl {
     url = "https://github.com/qutebrowser/qutebrowser/releases/download/v${version}/${name}.tar.gz";
-    sha256 = "09fa77rg1yrl8cksavxmgm9z2246s4d8wjbkl5jm1gsam345f7mz";
+    sha256 = "1ys8hxz8r0zgjj0wbf171l82vhk4gymgiirxv6mivh9fl4qami6r";
   };
 
   # Needs tox
