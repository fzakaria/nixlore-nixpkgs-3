From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tests fail due to failure to download curl source
Date: Sun, 17 Jul 2016 23:33:21 +0000
Message-ID: <16983.c233210728@nixpkgs.nixlore.dev>
In-Reply-To: <16983@nixpkgs.nixlore.dev>
References: <16983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16983#issuecomment-233210728
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is really weird. It's somehow deciding to rebuild the manual due to it (and some other places) referring to nixpkgs version. If I do this it works:

```
diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
index 50b1bb9..a393f1d 100644
--- a/nixos/doc/manual/default.nix
+++ b/nixos/doc/manual/default.nix
@@ -45,7 +45,7 @@ let
       exit 1
     fi
     ${libxslt.bin}/bin/xsltproc \
-      --stringparam revision '${revision}' \
+      --stringparam revision 'REV-WAS-HERE' \
       -o $out ${./options-to-docbook.xsl} $optionsXML
   '';

@@ -61,7 +61,7 @@ let
       cp ${../../modules/security/acme.xml} configuration/acme.xml
       cp ${../../modules/i18n/input-method/default.xml} configuration/input-methods.xml
       ln -s ${optionsDocBook} options-db.xml
-      echo "${version}" > version
+      echo "VER-WAS-HERE" > version
     '';

   toc = builtins.toFile "toc.xml"
diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
index cf8232c..4e14d69 100644
--- a/nixos/modules/tasks/filesystems.nix
+++ b/nixos/modules/tasks/filesystems.nix
@@ -44,7 +44,7 @@ let
         default = [ "defaults" ];
         example = [ "data=journal" ];
         description = "Options used to mount the file system.";
-      } // (if versionAtLeast lib.nixpkgsVersion "16.09" then {
+      } // (if true then {
         type = types.listOf types.str;
       } else {
         type = types.either types.commas (types.listOf types.str);

```

I have no idea how that has anything to do with just the luksroot test, though...
