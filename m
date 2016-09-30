From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] C14 : init
Date: Fri, 30 Sep 2016 23:17:08 +0000
Message-ID: <18845.c250873533@nixpkgs.nixlore.dev>
In-Reply-To: <18845@nixpkgs.nixlore.dev>
References: <18845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18845#issuecomment-250873533
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would do the following changes: 

``` diff
diff --git a/pkgs/applications/networking/c14/default.nix b/pkgs/applications/networking/c14/default.nix
index a3d1c5f..3a7e1c7 100644
--- a/pkgs/applications/networking/c14/default.nix
+++ b/pkgs/applications/networking/c14/default.nix
@@ -1,16 +1,14 @@
-{ stdenv, buildGoPackage, fetchgit }:
+{ stdenv, buildGoPackage, fetchFromGitHub }:

 buildGoPackage rec {
-  name = "c14-cli-${version}";
-  version = "09092016-${stdenv.lib.strings.substring 0 7 rev}";
-  rev = "e7c7c3cb214fd06df63530a4e861210e7a0a1b6c";
-
+  name = "c14-cli-2016-09-09";
   goPackagePath = "github.com/online-net/c14-cli";
   subPackages = [ "cmd/c14" ];
-  
-  src = fetchgit {
-    inherit rev;
-    url = "https://github.com/online-net/c14-cli";
+
+  src = fetchFromGitHub {
+    owner = "online-net";
+    repo = "c14-cli";
+    rev = "e7c7c3cb214fd06df63530a4e861210e7a0a1b6c";
     sha256 = "1k53lii2c04j8cy1bnyfvckl9fglprxp75cmbg15lrp9iic2w22a";
   };
```
