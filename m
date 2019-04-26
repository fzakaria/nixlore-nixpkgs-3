From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pforth: init at 28
Date: Fri, 26 Apr 2019 14:46:51 +0000
Message-ID: <59963.rc278981013@nixpkgs.nixlore.dev>
In-Reply-To: <59963.patch.1ae5e2775187@nixpkgs.nixlore.dev>
References: <59963@nixpkgs.nixlore.dev> <59963.patch.1ae5e2775187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59963#discussion_r278981013
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/pforth/default.nix b/pkgs/development/compilers/pforth/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "philburk";
> +    repo = "pforth";
> +    rev = "9190005e32c6151b76ac707b30eeb4d5d9dd1d36";
> +    sha256 = "0k3pmcgybsnwrxy75piyb2420r8d4ij190606js32j99062glr3x";
> +  };
> +
> +  buildPhase = ''

I think we can use makeFlags here:
```diff
--- c/pkgs/development/compilers/pforth/default.nix
+++ i/pkgs/development/compilers/pforth/default.nix
@@ -10,9 +10,7 @@ stdenv.mkDerivation rec {
     sha256 = "0k3pmcgybsnwrxy75piyb2420r8d4ij190606js32j99062glr3x";
   };
 
-  buildPhase = ''
-    cd build/unix && make all
-  '';
+  makeFlags = [ "SRCDIR=." "-f build/unix/Makefile" ];
 
   installPhase = ''
     mkdir -p $out/bin
```
