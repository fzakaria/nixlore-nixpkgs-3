From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodejs: use python3 if possible
Date: Sun, 19 Apr 2020 06:58:32 +0000
Message-ID: <84599.c616060181@nixpkgs.nixlore.dev>
In-Reply-To: <84599@nixpkgs.nixlore.dev>
References: <84599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84599#issuecomment-616060181
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar maybe you could change this to
```patch
diff --git a/nixos/modules/programs/npm.nix b/nixos/modules/programs/npm.nix
index f101a44587a..52810f526cd 100644
--- a/nixos/modules/programs/npm.nix
+++ b/nixos/modules/programs/npm.nix
@@ -14,9 +14,9 @@ in
       enable = mkEnableOption "<command>npm</command> global config";
 
       package = mkOption {
-        type = types.path;
+        type = types.path or null;
         description = "The npm package version / flavor to use";
-        default = pkgs.nodePackages.npm;
+        default = if hasAttr "npm" pkgs.nodePackages then pkgs.nodePackages.npm else null;
         example = literalExample "pkgs.nodePackages_13_x.npm";
       };
```
or add `npm` to both
```
pkgs/development/node-packages/node-packages-v12.json
pkgs/development/node-packages/node-packages-v13.json
```
and update with `pkgs/development/node-packages/generate.sh`
And while you are at it you could also add the missing standard gyp tools
```json
  "node-gyp",
  "node-gyp-build",
  "node-pre-gyp",
```
