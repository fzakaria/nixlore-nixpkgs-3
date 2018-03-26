From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: erlang: Build error caused by unrelated changes to `buildRubyGem`
Date: Mon, 26 Mar 2018 21:55:26 +0000
Message-ID: <36853.c376324865@nixpkgs.nixlore.dev>
In-Reply-To: <36853@nixpkgs.nixlore.dev>
References: <36853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36853#issuecomment-376324865
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can still produce non-functioning Erlang builds with those changes applied. As @kamilchm points out it seems to come down to few missing `.boot` files. An example difference between a good and a bad build:

```
--- tree1       2018-03-24 14:12:40.295145433 +0000
+++ tree2       2018-03-24 14:12:51.304084842 +0000
@@ -5,7 +5,7 @@
 │   ├── epmd -> ../lib/erlang/bin/epmd                                                                                                                                                                             
 │   ├── erl -> ../lib/erlang/bin/erl                                                                                                                                                                               
 │   ├── erlc -> ../lib/erlang/bin/erlc                                                                                                                                                                             
-│   ├── erl_call -> /nix/store/f0ncniw2g22k381ba74b8yp22j115skp-erlang-19.3.6.4/lib/erlang/lib/erl_interface-3.9.3/bin/erl_call                                                                                    
+│   ├── erl_call -> /nix/store/9llmw5m5mp1n524mq75dph1hlrgy56vs-erlang-19.3.6.4/lib/erlang/lib/erl_interface-3.9.3/bin/erl_call                                                                                    
 │   ├── escript -> ../lib/erlang/bin/escript                                                                                                                                                                       
 │   ├── run_erl -> ../lib/erlang/bin/run_erl                                                                                                                                                                       
 │   ├── to_erl -> ../lib/erlang/bin/to_erl                                                                                                                                                                         
@@ -22,10 +22,7 @@
 │       │   ├── no_dot_erlang.boot                                                                                                                                                                                 
 │       │   ├── run_erl                                                                                                                                                                                            
 │       │   ├── start                                                                                                                                                                                              
-│       │   ├── start.boot                                                                                                                                                                                         
-│       │   ├── start_clean.boot                                                                                                                                                                                   
 │       │   ├── start_erl                                                                                                                                                                                          
-│       │   ├── start_sasl.boot                                                                                                                                                                                    
 │       │   ├── start.script                                                                                                                                                                                       
 │       │   ├── to_erl                                                                                                                                                                                             
 │       │   └── typer                                                                                                                                                                                              
@@ -7724,4 +7721,4 @@
 └── nix-support                                                                                                                                                                                                    
     └── setup-hook                                                                                                                                                                                                 
 
-559 directories, 7165 files
+559 directories, 7162 files
```

Both store paths should be cached on Hydra and can be retrieved with `nix-store -r /nix/store/{f0ncniw2g22k381ba74b8yp22j115skp-erlang-19.3.6.4,9llmw5m5mp1n524mq75dph1hlrgy56vs-erlang-19.3.6.4}`. I can't find the build links right now but IIRC they were produced by different builders.

The missing boot files seem to be due to what's observed in https://github.com/NixOS/nixpkgs/issues/36823#issuecomment-372294868 - in short in my setup sandbox `/bin/sh` can't expand certain globs, those globs are needed to copy the `.boot` files. As I understand it some Hydra builders might still have this issue (EC2 builders specifically is my own personal speculation).

Locally applying

```diff
diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
index 6ea3ac73a4b..cf8fe1f6e56 100644
--- a/pkgs/development/interpreters/erlang/generic-builder.nix
+++ b/pkgs/development/interpreters/erlang/generic-builder.nix
@@ -68,6 +68,9 @@ in stdenv.mkDerivation ({
     patchShebangs make
 
     ${postPatch}
+
+    substituteInPlace erts/etc/unix/Install.src  \
+      --replace "#!/bin/sh" "${stdenv.shell}"
   '';
 
   preConfigure = ''
```

seems to produce more friendly Erlang (R19) that can build rebar, couchdb, and rabbitmq_server. I can't rebuild all Erlang things right now.
