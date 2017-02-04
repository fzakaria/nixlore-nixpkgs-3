From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squirrel-sql: init at 3.7.1
Date: Sat, 04 Feb 2017 07:21:50 +0000
Message-ID: <22426.rc99461600@nixpkgs.nixlore.dev>
In-Reply-To: <22426.patch.7d3db4f49109@nixpkgs.nixlore.dev>
References: <22426@nixpkgs.nixlore.dev> <22426.patch.7d3db4f49109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22426#discussion_r99461600
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/squirrel-sql/default.nix b/pkgs/development/tools/database/squirrel-sql/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    for pkg in ${builtins.concatStringsSep " " drivers}; do
> +      if test -n "$cp"; then
> +        cp="$cp:"
> +      fi
> +      cp="$cp"$(echo $pkg/share/java/*.jar | tr ' ' :)
> +    done
> +    makeWrapper $out/share/squirrel-sql/squirrel-sql.sh $out/bin/squirrel-sql \
> +      --set CLASSPATH "$cp"

I had to do the following change:

```diff
diff --git a/pkgs/development/tools/database/squirrel-sql/default.nix b/pkgs/development/tools/database/squirrel-sql/default.nix
index a3359693e0..320071bf0d 100644
--- a/pkgs/development/tools/database/squirrel-sql/default.nix
+++ b/pkgs/development/tools/database/squirrel-sql/default.nix
@@ -40,7 +40,8 @@ in stdenv.mkDerivation rec {
       cp="$cp"$(echo $pkg/share/java/*.jar | tr ' ' :)
     done
     makeWrapper $out/share/squirrel-sql/squirrel-sql.sh $out/bin/squirrel-sql \
-      --set CLASSPATH "$cp"
+      --set CLASSPATH "$cp" \
+      --set JAVA_HOME "${jre}"
 
     mkdir -p $out/share/icons/hicolor/32x32/apps
     ln -s $out/share/squirrel-sql/icons/acorn.png \
```
