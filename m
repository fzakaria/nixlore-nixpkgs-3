From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Use Nix-builtin fetchurl where possible
Date: Tue, 15 Jan 2019 17:50:44 +0000
Message-ID: <41147.c454486346@nixpkgs.nixlore.dev>
In-Reply-To: <41147@nixpkgs.nixlore.dev>
References: <41147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41147#issuecomment-454486346
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added a trace to find out how many fetchurl calls are non-standard when building my system:
```
    820 trace: downloadToTemp, name, postFetch, recursiveHash
     71 trace: postFetch
     65 trace: urls
     51 trace: name, postFetch
     31 trace: name
      2 trace: curlOpts, downloadToTemp, name, postFetch, recursiveHash
```
Pretty much. Please review patch, maybe I've did it wrong:
```
diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index 5f0c1384c79..d4b79ce918e 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -87,9 +87,17 @@ in

   # Passthru information, if any.
 , passthru ? {}
-}:
+}@args:

-assert sha512 != "" -> builtins.compareVersions "1.11" builtins.nixVersion <= 0;
+let allURLs = if args ? url then [url] else urls;
+    isMirror = lib.hasPrefix "mirror";
+    nonStandardArgs = (builtins.removeAttrs args ["sha256" "url" "meta" "sha512"])
+      // (if (lib.any isMirror allURLs) then { isMirror = true; } else {});
+    nonStandardArgsString = lib.concatStringsSep ", " (builtins.attrNames nonStandardArgs);
+    in
+
+assert (if nonStandardArgs != {} then (builtins.trace nonStandardArgsString) else lib.id)
+  sha512 != "" -> builtins.compareVersions "1.11" builtins.nixVersion <= 0;

 let
   urls_ =
```
EDIT: fix bug in script
