From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polyml: 5.6 -> 5.7
Date: Sun, 18 Jun 2017 07:41:14 +0000
Message-ID: <26683.c309262260@nixpkgs.nixlore.dev>
In-Reply-To: <26683@nixpkgs.nixlore.dev>
References: <26683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26683#issuecomment-309262260
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would also enable the following:

```diff
diff --git a/pkgs/development/compilers/polyml/default.nix b/pkgs/development/compilers/polyml/default.nix                                                                                    
index 3ad8585edf..ddad79a577 100644                                                                                                                                                           
--- a/pkgs/development/compilers/polyml/default.nix                                                                                                                                           
+++ b/pkgs/development/compilers/polyml/default.nix                                                                                                                                           
@@ -1,4 +1,4 @@                                                                                                                                                                               
-{ stdenv, fetchFromGitHub, autoreconfHook }:                                                                                                                                                 
+{ stdenv, fetchFromGitHub, autoreconfHook, gmp, libffi }:                                                                                                                                    
                                                                                                                                                                                              
 stdenv.mkDerivation rec {                                                                                                                                                                    
   name = "polyml-${version}";                                                                                                                                                                
@@ -8,7 +8,10 @@ stdenv.mkDerivation rec {                                                                                                                                                    
     substituteInPlace configure.ac --replace stdc++ c++                                                                                                                                      
   '';                                                                                                                                                                                        
                                                                                                                                                                                              
-  buildInputs = stdenv.lib.optional stdenv.isDarwin autoreconfHook;                                                                                                                          
+  buildInputs = [libffi gmp] ++                                                                                                                                                              
+    stdenv.lib.optional stdenv.isDarwin autoreconfHook;                                                                                                                                      
+                                                                                                                                                                                             
+  configureFlags = ["--enable-shared" "--with-system-libffi" "--with-gmp"];                                                                                                                  
                                                                                                                                                                                              
   src = fetchFromGitHub {                                                                                                                                                                    
     owner = "polyml";     
```
