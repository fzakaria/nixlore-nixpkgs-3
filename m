From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disper: repair missing libXrandr and libX11 dependencies
Date: Sat, 09 Jul 2016 21:08:49 +0000
Message-ID: <16438.c231556024@nixpkgs.nixlore.dev>
In-Reply-To: <16438@nixpkgs.nixlore.dev>
References: <16438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16438#issuecomment-231556024
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be an issue with multiple outputs, `disper -l` works for me with the following change to the PR:

``` diff
diff --git a/pkgs/tools/misc/disper/default.nix b/pkgs/tools/misc/disper/default.nix
index ea503b9..5042c33 100644
--- a/pkgs/tools/misc/disper/default.nix
+++ b/pkgs/tools/misc/disper/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {

   postInstall = ''
       wrapProgram $out/bin/disper \
-      --prefix "LD_LIBRARY_PATH" : "${xorg.libXrandr}/lib:${xorg.libX11.out}/lib"
+      --prefix "LD_LIBRARY_PATH" : "${xorg.libXrandr.out}/lib:${xorg.libX11.out}/lib"

   '';
```
