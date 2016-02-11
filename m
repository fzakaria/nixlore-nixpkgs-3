From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?./pkgs/misc/vim-plugins/default.nix:2:1_called_without_required?= =?utf-8?q?_argument_=E2=80=98Cocoa=E2=80=99,_at_./lib/customisation.nix:5?= =?utf-8?q?6:12?=
Date: Thu, 11 Feb 2016 10:16:31 +0000
Message-ID: <12931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12931
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

trace: https://gist.github.com/steveeJ/4ac6baacccbca09863f7

This happens for a while now. The following patch seems to help a little

``` patch
diff --git a/pkgs/misc/vim-plugins/default.nix b/pkgs/misc/vim-plugins/default.nix
index 84386ef..74c6b64 100644
--- a/pkgs/misc/vim-plugins/default.nix
+++ b/pkgs/misc/vim-plugins/default.nix
@@ -2,7 +2,7 @@
 { fetchurl, bash, stdenv, python, go, cmake, vim, vimUtils, perl, ruby, unzip
 , which, fetchgit, fetchFromGitHub, fetchhg, fetchzip, llvmPackages, zip
 , vim_configurable, vimPlugins, xkb_switch, git
-, Cocoa
+, Cocoa ? null
 }:

 let
```

I get build failures of other packages later of which I don't know if they're related. Currently, bash is the next fail in line.

/cc @jagajaga

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12931
