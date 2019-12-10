From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add trilium server and module
Date: Tue, 10 Dec 2019 03:44:52 +0000
Message-ID: <75047.rc355831789@nixpkgs.nixlore.dev>
In-Reply-To: <75047.patch.ebf3f1fe784c@nixpkgs.nixlore.dev>
References: <75047@nixpkgs.nixlore.dev> <75047.patch.ebf3f1fe784c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75047#discussion_r355831789
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/trilium/default.nix b/pkgs/applications/office/trilium/default.nix
> @@ -101,6 +102,9 @@ in {
>        exec ./node/bin/node src/www
>        EOF
>        chmod a+x $out/bin/trilium-server
> +
> +      cd $out/share/trilium-server
> +      patch -p1 < "${ ./0001-Use-console-logger-instead-of-rolling-files.patch }"

You can use the patchPhase built into stdenv to apply the patch. Note, the patch will apply before the installPhase:
```
diff --git a/pkgs/applications/office/trilium/default.nix b/pkgs/applications/office/trilium/default.nix
index 579fe1a7c58..2c8c2b47eab 100644
--- a/pkgs/applications/office/trilium/default.nix
+++ b/pkgs/applications/office/trilium/default.nix
@@ -91,6 +91,8 @@ in {
       libxkbfile
     ];
 
+    patches = [ ./0001-Use-console-logger-instead-of-rolling-files.patch ];
+
     installPhase = ''
       mkdir -p $out/bin
       mkdir -p $out/share/trilium-server
@@ -104,7 +106,6 @@ in {
       chmod a+x $out/bin/trilium-server
 
       cd $out/share/trilium-server
-      patch -p1 < "${ ./0001-Use-console-logger-instead-of-rolling-files.patch }"
     '';
   };
 }
```
