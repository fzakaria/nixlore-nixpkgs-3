From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redeclipse: init at 1.6.0
Date: Sun, 05 May 2019 08:19:43 +0000
Message-ID: <60952.rc281010257@nixpkgs.nixlore.dev>
In-Reply-To: <60952.rc280998428@nixpkgs.nixlore.dev>
References: <60952@nixpkgs.nixlore.dev> <60952.rc280998428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60952#discussion_r281010257
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/redeclipse/default.nix b/pkgs/games/redeclipse/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +  ];
> +
> +  sourceRoot = "base";
> +
> +  makeFlags = [ "-C src/" "prefix=$(out)" ];
> +
> +  patchPhase = ''
> +    # -ffast-math  triggers a bug in the gamma function.

It's fixed if you apply this as a patch: https://github.com/red-eclipse/base/commit/b16b4963c1ad81bb9ef784bc4913a4c8ab5f1bb4

They haven't made a release since. But it's fixed on their master.

```diff
diff --git c/pkgs/games/redeclipse/default.nix i/pkgs/games/redeclipse/default.nix                       
index cf4e974c04a..9587daba7b3 100644                                                                    
--- c/pkgs/games/redeclipse/default.nix                                                                  
+++ i/pkgs/games/redeclipse/default.nix                                                                  
@@ -1,4 +1,4 @@                                                                                          
-{ stdenv, fetchFromGitHub                                                                               
+{ stdenv, fetchFromGitHub, fetchurl                                                                     
 , curl, ed, pkgconfig, zlib, libX11                                                                     
 , SDL2, SDL2_image, SDL2_mixer                                                                          
 }:                                                                                                      
@@ -68,15 +68,19 @@ stdenv.mkDerivation rec {                                                            
     SDL2 SDL2_image SDL2_mixer                                                                          
   ];                                                                                                    
                                                                                                         
+  patches = [                                                                                           
+    # "remove gamma name hack" - Can't find `____gammaf128_r_finite` otherwise                          
+    # Is likely to be included in next release                                                          
+    (fetchurl {                                                                                         
+      url = "https://github.com/red-eclipse/base/commit/b16b4963c1ad81bb9ef784bc4913a4c8ab5f1bb4.diff"; 
+      sha256 = "099ci77c67pyznjqrfsr14qnfc5fg7vccl6mldxcafnwiqw0wk3m";                                  
+    })                                                                                                  
+  ];                                                                                                    
+                                                                                                        
   sourceRoot = "base";                                                                                  
                                                                                                         
   makeFlags = [ "-C src/" "prefix=$(out)" ];                                                            
                                                                                                         
-  patchPhase = ''                                                                                       
-    # -ffast-math  triggers a bug in the gamma function.                                                
-    sed -i 's/ -ffast-math//' src/Makefile                                                              
-  '';                                                                                                   
-                                                                                                        
```
