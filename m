From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginx service: add nested locations support
Date: Tue, 01 Mar 2022 01:28:46 +0000
Message-ID: <40303.rc816380169@nixpkgs.nixlore.dev>
In-Reply-To: <40303.patch.36ee2688d059@nixpkgs.nixlore.dev>
References: <40303@nixpkgs.nixlore.dev> <40303.patch.36ee2688d059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40303#discussion_r816380169
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/location-options.nix b/nixos/modules/services/web-servers/nginx/location-options.nix
> @@ -7,6 +7,7 @@
>  
>  with lib;
>  
> +let self =

Suggestion: Instead of doing the recursion here, do it in `./vhost-options.nix` by doing

```diff
diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
index c4e8285dc48..d687cb8ab2d 100644
--- a/nixos/modules/services/web-servers/nginx/vhost-options.nix
+++ b/nixos/modules/services/web-servers/nginx/vhost-options.nix
@@ -271,9 +271,12 @@ with lib;
     };
 
     locations = mkOption {
-      type = types.attrsOf (types.submodule (import ./location-options.nix {
-        inherit lib;
-      }));
+      type =
+        let
+          locationsType = types.attrsOf (types.submodule (import ./location-options.nix {
+            inherit lib locationsType;
+          }));
+        in locationsType;
       default = {};
       example = literalExpression ''
         {
```

Then you can take the `locationsType` argument in this module (though it's passed a bit unconventional, but that's another issue), and use that directly as the type for the `locations` option.
