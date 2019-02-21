From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dasht: init at v2.3.0
Date: Thu, 21 Feb 2019 11:46:21 +0000
Message-ID: <56099.rc258893021@nixpkgs.nixlore.dev>
In-Reply-To: <56099.patch.6490466c7dcc@nixpkgs.nixlore.dev>
References: <56099@nixpkgs.nixlore.dev> <56099.patch.6490466c7dcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56099#discussion_r258893021
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/dasht/default.nix b/pkgs/tools/misc/dasht/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    cp bin/* $out/bin/
> +
> +    mkdir -p $out/share/man
> +    cp man/man1/* $out/share/man/

please use man1 subdir
```diff
--- c/pkgs/tools/misc/dasht/default.nix
+++ i/pkgs/tools/misc/dasht/default.nix
@@ -32,8 +32,8 @@ stdenv.mkDerivation rec {
     mkdir -p $out/bin
     cp bin/* $out/bin/
 
-    mkdir -p $out/share/man
-    cp man/man1/* $out/share/man/
+    mkdir -p $out/share/man/man1
+    cp man/man1/* $out/share/man/man1
 
     for i in $out/bin/*; do
       echo "Wrapping $i"
```
