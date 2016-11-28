From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Release-16.09 had "most" i686 builds fail
Date: Mon, 28 Nov 2016 01:34:19 +0000
Message-ID: <20758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20758
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

All at once, Hydra is showing +4000 broken builds: https://hydra.nixos.org/eval/1307978

This is preventing stable from moving forward.

I'd be surprised if this diff caused it:
```diff
commit ca9f853bd7115d1ad67114dfa9c08a51ea79042c
Merge: 5db1d94 207b7cd
Author: Jörg Thalheim <joerg@higgsboson.tk>
Date:   Sun Nov 27 09:37:05 2016 +0100

    Merge pull request #20700 from sh01/help2man_fixhash
    
    help2man: fix source file hash

commit 207b7cd63c361b9ce2c2088f35c8302e34ebc56b
Author: Ricardo M. Correia <rcorreia@wizy.org>
Date:   Mon Oct 3 18:31:54 2016 +0200

    help2man: fix hash
    
    (cherry picked from commit 2ad13953a45a54816b73632277dcdbeda063827e)
diff --git a/pkgs/development/tools/misc/help2man/default.nix b/pkgs/development/tools/misc/help2man/default.nix
index 6839335..8bf3db5 100644
--- a/pkgs/development/tools/misc/help2man/default.nix
+++ b/pkgs/development/tools/misc/help2man/default.nix
@@ -5,7 +5,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "mirror://gnu/help2man/${name}.tar.xz";
-    sha256 = "0miqq77ssk5rgsc9xlv7k5n2wk2c5wv2m1kh4zhbwrggfmjaycn2";
+    sha256 = "0lvp4306f5nq08f3snffs5pp1zwv8l35z6f5g0dds51zs6bzdv6l";
   };
 
   buildInputs = [ makeWrapper perl gettext LocaleGettext ];
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20758
