From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cmus is broken
Date: Sun, 06 Aug 2017 18:27:41 +0000
Message-ID: <27966.c320523718@nixpkgs.nixlore.dev>
In-Reply-To: <27966@nixpkgs.nixlore.dev>
References: <27966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27966#issuecomment-320523718
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
diff --git a/pkgs/applications/audio/cmus/default.nix b/pkgs/applications/audio/cmus/default.nix
index c934624843..ce0b005744 100644
--- a/pkgs/applications/audio/cmus/default.nix
+++ b/pkgs/applications/audio/cmus/default.nix
@@ -111,7 +111,7 @@ stdenv.mkDerivation rec {
 
   patches = [ ./option-debugging.patch ];
 
-  configurePhase = "./configure " + concatStringsSep " " ([
+  configurePhase = "LD='' ./configure " + concatStringsSep " " ([
     "prefix=$out"
     "CONFIG_WAV=y"
   ] ++ concatMap (a: a.flags) opts);
```
seems to make it compile again.
