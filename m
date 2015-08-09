From: "micahcowan" <micahcowan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `libev` and `python2.7-gevent` broken on darwin
Date: Sun, 09 Aug 2015 21:09:20 +0000
Message-ID: <7275.c129240538@nixpkgs.nixlore.dev>
In-Reply-To: <7275@nixpkgs.nixlore.dev>
References: <7275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7275#issuecomment-129240538
X-GitHub-Login: micahcowan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the same "is not supported" error. I was able to work around it by forking nixpkgs as described at https://nixos.org/wiki/Nix_Modifying_Packages, applying the CFLAGS patch provided by @mnacamura, and additionally I needed to change the platforms line for gevent in order to get nix-env to let me install without the "is not supported" error. The full patch against current nixpkgs (e8e206) that worked for me is:

``` diff
diff --git a/pkgs/development/libraries/libev/default.nix b/pkgs/development/libraries/libev/default.nix
index d27df16..d55401c 100644
--- a/pkgs/development/libraries/libev/default.nix
+++ b/pkgs/development/libraries/libev/default.nix
@@ -14,6 +14,7 @@ stdenv.mkDerivation rec {
   # Check if this is still necessary on upgrade
   NIX_CFLAGS_COMPILE = if stdenv.cc.isClang then "-std=c99" else null;

+  CFLAGS = stdenv.lib.optionalString stdenv.isDarwin "-std=gnu99";
   meta = {
     description = "A high-performance event loop/event model with lots of features";
     maintainers = [ stdenv.lib.maintainers.raskin ];
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 247955e..dd2e7b6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6178,13 +6178,14 @@ let
     '';

     buildInputs = with self; [ pkgs.libev ];
+    CFLAGS = stdenv.lib.optionalString stdenv.isDarwin "-std=gnu99";
     propagatedBuildInputs = optionals (!isPyPy) [ self.greenlet ];

     meta = {
       description = "Coroutine-based networking library";
       homepage = http://www.gevent.org/;
       license = licenses.mit;
-      platforms = platforms.linux;
+      platforms = with platforms; linux ++ darwin;
       maintainers = with maintainers; [ bjornfor ];
     };
   };
```

(h/t @sickill :) )
