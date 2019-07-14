From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtutilities: init at 5.13.0
Date: Sun, 14 Jul 2019 15:16:51 +0000
Message-ID: <64570.rc303248867@nixpkgs.nixlore.dev>
In-Reply-To: <64570.rc303213306@nixpkgs.nixlore.dev>
References: <64570@nixpkgs.nixlore.dev> <64570.rc303213306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64570#discussion_r303248867
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qtutilities/default.nix b/pkgs/development/libraries/qtutilities/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Martchus";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "03drxwpr3xdh4hm8pkd5mhjs0mzhz6634ldyq78pml39ciqm51nl";
> +  };
> +
> +  buildInputs = [ qt5.qtbase cpp-utilities ];

But I get the `error: undefined variable 'qtbase' at ..`. What about the imports?

EDIT: using the following changes (not committed):

```patch
diff --git i/pkgs/development/libraries/qtutilities/default.nix w/pkgs/development/libraries/qtutilities/default.nix
index 63cae0f03b8..ab2f0c543c8 100644
--- i/pkgs/development/libraries/qtutilities/default.nix
+++ w/pkgs/development/libraries/qtutilities/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, qt5, cpp-utilities, cmake, pkgconfig }:
+{ stdenv, fetchFromGitHub, cpp-utilities, cmake, pkgconfig }:
 
 stdenv.mkDerivation rec {
   pname = "qtutilities";
@@ -11,8 +11,8 @@ stdenv.mkDerivation rec {
     sha256 = "03drxwpr3xdh4hm8pkd5mhjs0mzhz6634ldyq78pml39ciqm51nl";
   };
 
-  buildInputs = [ qt5.qtbase cpp-utilities ];
-  nativeBuildInputs = [ cmake qt5.qttools ];
+  buildInputs = [ qtbase cpp-utilities ];
+  nativeBuildInputs = [ cmake qttools ];
 
   meta = with stdenv.lib; {
     homepage = "https://github.com/Martchus/qtutilities";
```

BTW thanks for the thorough guidance, I'm sorry I'm not super responsive, I work at the weekends..
