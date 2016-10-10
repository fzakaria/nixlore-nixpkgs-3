From: "sheenobu" <sheenobu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GOROOT missing bin/go
Date: Mon, 10 Oct 2016 03:48:05 +0000
Message-ID: <16387.c252534227@nixpkgs.nixlore.dev>
In-Reply-To: <16387@nixpkgs.nixlore.dev>
References: <16387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16387#issuecomment-252534227
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still an issue. For go 1.7, the change is simple (listed below and waiting to finish building/testing). For 1.6 and below the change is a little more complicated. We may just want go 1.6 and below to use the same preFixup, install, and configure phases (if possible).

```
diff --git a/pkgs/development/compilers/go/1.7.nix b/pkgs/development/compilers/go/1.7.nix
index 0f78646..4da9d4d 100644
--- a/pkgs/development/compilers/go/1.7.nix
+++ b/pkgs/development/compilers/go/1.7.nix
@@ -138,7 +138,7 @@ stdenv.mkDerivation rec {

   preFixup = ''
     rm -r $out/share/go/pkg/bootstrap
-    mv $out/share/go/bin $out/bin
+    ln -s $out/share/go/bin $out/bin
   '';
```

EDIT: soft link, not hard link. still testing...
