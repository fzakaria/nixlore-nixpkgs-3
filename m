From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add trilium server and module
Date: Tue, 10 Dec 2019 04:06:59 +0000
Message-ID: <75047.rc355835669@nixpkgs.nixlore.dev>
In-Reply-To: <75047.patch.ebf3f1fe784c@nixpkgs.nixlore.dev>
References: <75047@nixpkgs.nixlore.dev> <75047.patch.ebf3f1fe784c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75047#discussion_r355835669
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/trilium/default.nix b/pkgs/applications/office/trilium/default.nix
> @@ -58,13 +67,40 @@ in {
> [...]
> +    ];
> +
> +    installPhase = ''
> +      mkdir -p $out/bin
> +      mkdir -p $out/share/trilium-server
> +
> +      cp -r ./* $out/share/trilium-server
> +      cat > $out/bin/trilium-server <<EOF

I keep thinking there must be an idiomatic way of creating the launch script so that it's not necessary to generate a script within a script.

I think the problem is that upstream doesn't provide a script to run trilium-server. Their recommended deployment method seems to be Docker, in which case they run node, just like in this script. That leads me to think a patch should be used to add a launch script, but then the script would need to be patched up to take the Nix store paths into account.

Another way is to use `pkgs.writeScript`, which would create the script in the Nix store, but not at a path of your choosing. Which means you'd essentially have three packages: trilium-desktop, trilium-server, and (for example) trilium-server-launcher. This might be overkill ;)

A simple change would be to move this into the postFixup phase. It would have the same effect, but this is the phase where typically things like wrapper scripts are created:
```
diff --git a/pkgs/applications/office/trilium/default.nix b/pkgs/applications/office/trilium/default.nix
index 2c8c2b47eab..28956d2a7c7 100644
--- a/pkgs/applications/office/trilium/default.nix
+++ b/pkgs/applications/office/trilium/default.nix
@@ -98,14 +98,15 @@ in {
       mkdir -p $out/share/trilium-server
 
       cp -r ./* $out/share/trilium-server
+    '';
+
+    postFixup = ''
       cat > $out/bin/trilium-server <<EOF
       #!${stdenv.cc.shell}
       cd $out/share/trilium-server
       exec ./node/bin/node src/www
       EOF
       chmod a+x $out/bin/trilium-server
-
-      cd $out/share/trilium-server
     '';
   };
 }
```
