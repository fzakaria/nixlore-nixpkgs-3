From: "paraseba" <paraseba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Postgis extension doesn't work
Date: Wed, 18 May 2016 07:14:05 +0000
Message-ID: <15512.c219944961@nixpkgs.nixlore.dev>
In-Reply-To: <15512@nixpkgs.nixlore.dev>
References: <15512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15512#issuecomment-219944961
X-GitHub-Login: paraseba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think something like the following _could_ work, but unfortunately I can't test it because my tree is not building (zfs problems) and I don't know how to build a nixos module independently. Any chance you could give it a try @thall ?

``` diff
diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index 80ee32f..aabbfa5 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -11,7 +11,7 @@ let
     if cfg.extraPlugins == [] then pg
     else pkgs.buildEnv {
       name = "postgresql-and-plugins-${(builtins.parseDrvName pg.name).version}";
-      paths = [ pg ] ++ cfg.extraPlugins;
+      paths = concatMap ( p: [ p (getLib p) ] ) ( [ pg ] ++ cfg.extraPlugins );
       postBuild =
         ''
           mkdir -p $out/bin
```
