From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Fix pam_kwallet5 integration
Date: Fri, 25 Aug 2017 14:27:22 +0000
Message-ID: <28470.c324936338@nixpkgs.nixlore.dev>
In-Reply-To: <28470@nixpkgs.nixlore.dev>
References: <28470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28470#issuecomment-324936338
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I'm pretty sure things have changed since then. This is basically the only code in stdenv builder that cares about the first output:

````
176     local propagaterOutput="$outputDev"
177     if [ -z "$propagaterOutput" ]; then
178         propagaterOutput="$outputFirst"
179     fi
````

where `outputDev` is initialized to either "$dev" or "$out":
````
32 _overrideFirst outputDev "dev" "out"
````

(it's also dead code I think, since the stdenv builder explodes in other ways if there is no `out` output, so no matter what `outputDev` will be initialized).

Also I did get a clean compile of kwallet with this change (though of course that doesn't seem to be everything):
````
diff --git a/pkgs/development/libraries/kde-frameworks/default.nix b/pkgs/development/libraries/kde-frameworks/default.nix
index d5995459fd..51b8140def 100644
--- a/pkgs/development/libraries/kde-frameworks/default.nix
+++ b/pkgs/development/libraries/kde-frameworks/default.nix
@@ -78,7 +78,7 @@ let
             inherit (args) name;
             inherit (srcs."${name}") src version;
 
-            outputs = args.outputs or [ "out" "dev" "bin" ];
+            outputs = args.outputs or [ "bin" "dev" "out" ];
             hasBin = lib.elem "bin" outputs;
             hasDev = lib.elem "dev" outputs;
 
````
