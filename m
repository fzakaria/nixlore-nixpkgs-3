From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mailutils fails to build on master
Date: Wed, 19 Jul 2017 13:09:37 +0000
Message-ID: <27475.c316380836@nixpkgs.nixlore.dev>
In-Reply-To: <27475@nixpkgs.nixlore.dev>
References: <27475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27475#issuecomment-316380836
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ cat pkgs/tools/networking/mailutils/cc-wrapper.sh                                                                                                                                        ~/nixpkgs
unset POSIXLY_CORRECT
cc=$1
shift
"$cc" "$@"
$ git diff
diff --git a/pkgs/tools/networking/mailutils/default.nix b/pkgs/tools/networking/mailutils/default.nix               
index f83ea004db..7b4fa483ab 100644                 
--- a/pkgs/tools/networking/mailutils/default.nix        
+++ b/pkgs/tools/networking/mailutils/default.nix      
@@ -20,6 +20,10 @@ stdenv.mkDerivation rec {                                                                                                                                                                      
       */Makefile{,.in,.am}                         
   '';                                                                                                                                                                                                            
                                                                                                      
+  preConfigure = ''                                                                            
+    CC="${stdenv.shell} ${./cc-wrapper.sh} ${stdenv.cc}/bin/${stdenv.cc.cc.CC}"                                                                                                                                  
+  '';                                                                                             
+                                                                                                                                                                                                                 
   configureFlags = [                              
     "--with-gsasl"
     "--with-gssapi=${gss}"
```

To be clear - I'm not proposing this as a solution, this was merely to test the hypothesis.. It does make the build succeed though 😆
