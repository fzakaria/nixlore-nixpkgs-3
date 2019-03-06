From: "vidbina" <vidbina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update ganttproject-bin from 2.7.2 to 2.8.10
Date: Wed, 06 Mar 2019 12:55:34 +0000
Message-ID: <54536.rc262927922@nixpkgs.nixlore.dev>
In-Reply-To: <54536.rc250802547@nixpkgs.nixlore.dev>
References: <54536@nixpkgs.nixlore.dev> <54536.rc250802547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54536#discussion_r262927922
X-GitHub-Login: vidbina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ganttproject-bin/default.nix b/pkgs/applications/misc/ganttproject-bin/default.nix
> @@ -28,18 +30,20 @@ stdenv.mkDerivation rec {
>        categories = "Office;Application;";
>      };
>  
> +    javaOptions = []
> +      ++ lib.optional enableAntiAliasing "-Dawt.useSystemAAFontSettings=on";

@Mic92 and @Lassulus, I just removed the Java options that I previously pushed as

```diff
diff --git a/pkgs/applications/misc/ganttproject-bin/default.nix b/pkgs/applications/misc/ganttproject-bin/default.nix
index 08b9f714588..0c91b7a055a 100644
--- a/pkgs/applications/misc/ganttproject-bin/default.nix
+++ b/pkgs/applications/misc/ganttproject-bin/default.nix
@@ -1,5 +1,7 @@
-{ stdenv, fetchzip, makeDesktopItem, makeWrapper
-, jre }:
+{ stdenv, lib, fetchzip, makeDesktopItem, makeWrapper
+, jre
+, enableAntiAliasing ? false
+}:
 
 stdenv.mkDerivation rec {
   name = "ganttproject-bin-${version}";
@@ -28,13 +30,18 @@ stdenv.mkDerivation rec {
       categories = "Office;Application;";
     };
 
+    javaOptions = []
+      ++ lib.optional enableAntiAliasing "-Dawt.useSystemAAFontSettings=on";
+
   in ''
     mkdir -pv "$out/share/ganttproject"
     cp -rv *  "$out/share/ganttproject"
 
     mkdir -pv "$out/bin"
     wrapProgram "$out/share/ganttproject/ganttproject" \
-      --set JAVA_HOME "${jre}"
+      --set JAVA_HOME "${jre}" \
+      --set _JAVA_OPTIONS "${builtins.toString javaOptions}"
+
     mv -v "$out/share/ganttproject/ganttproject" "$out/bin"
 
     cp -rv "${desktopItem}/share/applications" "$out/share"
```

such that users can handle this themselves if they need to.
