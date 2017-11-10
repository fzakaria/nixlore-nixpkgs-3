From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ibus: 1.5.16 -> 1.5.17, fix
Date: Fri, 10 Nov 2017 20:23:23 +0000
Message-ID: <31094.c343576465@nixpkgs.nixlore.dev>
In-Reply-To: <31094@nixpkgs.nixlore.dev>
References: <31094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31094#issuecomment-343576465
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting this error:

```
error: anonymous function at /home/cstrahan/src/nixpkgs/pkgs/tools/inputmethods/ibus/default.nix:1:1 called without required argument 'gconf', at /home/cstrahan/src/nixpkgs/lib/customisation.nix:74:12
```

This should fix that:

```patch
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7383df20c0e..4ddc23072a8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1474,7 +1474,7 @@ with pkgs;
   skktools = callPackage ../tools/inputmethods/skk/skktools { };
 
   ibus = callPackage ../tools/inputmethods/ibus {
-    inherit (gnome3) dconf glib;
+    inherit (gnome3) gconf dconf glib;
   };
 
   ibus-qt = callPackage ../tools/inputmethods/ibus/ibus-qt.nix { };
```
