From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] new Go support function 'buildGoPackage'
Date: Mon, 02 Feb 2015 12:17:17 +0000
Message-ID: <4222.c72448387@nixpkgs.nixlore.dev>
In-Reply-To: <4222@nixpkgs.nixlore.dev>
References: <4222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4222#issuecomment-72448387
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was even able to build `go13Packages.net`. This is a quick diff for having go14Packages and go13Packages:

```
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7594,14 +7594,24 @@ let

   ### DEVELOPMENT / GO MODULES

-  buildGoPackage = import ../development/go-modules/generic {
-    inherit go;
-  };
+  go13Packages = recurseIntoAttrs (callPackage ./go-packages.nix {
+    go = go_1_3;
+    buildGoPackage = import ../development/go-modules/generic {
+      go = go_1_3;
+    };
+    overrides = (config.goPackageOverrides or (p: {})) pkgs;
+  });

-  goPackages = recurseIntoAttrs (callPackage ./go-packages.nix {
+  go14Packages = recurseIntoAttrs (callPackage ./go-packages.nix {
+    go = go_1_4;
+    buildGoPackage = import ../development/go-modules/generic {
+      go = go_1_4;
+    };
     overrides = (config.goPackageOverrides or (p: {})) pkgs;
   });

+  goPackages = go14Packages;
+
   ### DEVELOPMENT / LISP MODULES

   asdf = callPackage ../development/lisp-modules/asdf {
```

Will try this PR for a couple of real projects.
