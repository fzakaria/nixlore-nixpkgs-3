From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pforth: init at 28
Date: Fri, 26 Apr 2019 14:48:04 +0000
Message-ID: <59963.rc278981466@nixpkgs.nixlore.dev>
In-Reply-To: <59963.patch.1ae5e2775187@nixpkgs.nixlore.dev>
References: <59963@nixpkgs.nixlore.dev> <59963.patch.1ae5e2775187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59963#discussion_r278981466
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/pforth/default.nix b/pkgs/development/compilers/pforth/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +
> +  buildPhase = ''
> +    cd build/unix && make all
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin

nitpick, use `install`
```diff
--- c/pkgs/development/compilers/pforth/default.nix
+++ i/pkgs/development/compilers/pforth/default.nix
@@ -15,8 +15,7 @@ stdenv.mkDerivation rec {
   '';
 
   installPhase = ''
-    mkdir -p $out/bin
-    cp pforth_standalone $out/bin/pforth
+    install -Dm755 pforth_standalone $out/bin/pforth
   '';
```
