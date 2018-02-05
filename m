From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add new package "ncpamixer"
Date: Mon, 05 Feb 2018 15:23:13 +0000
Message-ID: <34564.rc166003749@nixpkgs.nixlore.dev>
In-Reply-To: <34564.patch.22df03f39e0b@nixpkgs.nixlore.dev>
References: <34564@nixpkgs.nixlore.dev> <34564.patch.22df03f39e0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34564#discussion_r166003749
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ncpamixer/default.nix b/pkgs/applications/audio/ncpamixer/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    sha256 = "01kvd0pg5yraymlln5xdzqj1r6adxfvvza84wxn2481kcxfral54";
> +  };
> +
> +  buildInputs = [ ncurses libpulseaudio ];
> +  nativeBuildInputs = [ cmake pkgconfig ];
> +
> +  configurePhase = ''
> +    make PREFIX=$out

While this works I think the proper approach would be:

```patch
--- a/pkgs/applications/audio/ncpamixer/default.nix
+++ b/pkgs/applications/audio/ncpamixer/default.nix
@@ -16,7 +16,11 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake pkgconfig ];

   configurePhase = ''
-    make PREFIX=$out
+    make PREFIX=$out build/Makefile
+  '';
+
+  buildPhase = ''
+    make build
   '';

   meta = with stdenv.lib; {
```

Otherwise you are building the project in the configure phase.
