From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ARM SD card image expressions
Date: Sat, 25 Jul 2015 11:31:26 +0000
Message-ID: <8978.c124836014@nixpkgs.nixlore.dev>
In-Reply-To: <8978@nixpkgs.nixlore.dev>
References: <8978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8978#issuecomment-124836014
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I squashed in this diff:

```
diff --git a/nixos/modules/installer/cd-dvd/sd-image.nix b/nixos/modules/installer/cd-dvd/sd-image.nix
index 0356756..12b4f30 100644
--- a/nixos/modules/installer/cd-dvd/sd-image.nix
+++ b/nixos/modules/installer/cd-dvd/sd-image.nix
@@ -21,6 +21,7 @@ in
 {
   options.sdImage = {
     storePaths = mkOption {
+      type = with types; listOf package;
       example = literalExample "[ pkgs.stdenv ]";
       description = ''
         Derivations to be included in the Nix store in the generated SD image.
Stage this hunk [y,n,q,a,d,/,j,J,g,e,?]? y
@@ -28,9 +29,10 @@ in
     };

     bootSize = mkOption {
+      type = types.int;
       default = 128;
       description = ''
-        Size of the /boot partition.
+        Size of the /boot partition, in megabytes.
       '';
     };
```
