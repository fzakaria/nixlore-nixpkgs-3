From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.nemo: init at 4.4.1
Date: Mon, 20 Jan 2020 20:02:52 +0000
Message-ID: <77979.rc368708826@nixpkgs.nixlore.dev>
In-Reply-To: <77979.rc368258525@nixpkgs.nixlore.dev>
References: <77979@nixpkgs.nixlore.dev> <77979.rc368258525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77979#discussion_r368708826
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/nemo/default.nix b/pkgs/desktops/cinnamon/nemo/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    sha256 = "0sskq0rssxvna937md446x1489hkhxys1zq03hvl8asjqa259w2q";
> +  };
> +
> +  patches = [ ./0001-patch-datadir.patch ./0002-patch-remove-update-mime-db-script.patch ];
> +
> +  NIX_CFLAGS_COMPILE = [ "-I${glib.dev}/include/gio-unix-2.0" ]; # TODO: https://github.com/NixOS/nixpkgs/issues/36468

> How does one do that? Just mesonFlags = [ "-I... ?

@mkg20001 The following works, I have just tried it:

```diff
--- a/pkgs/desktops/cinnamon/nemo/default.nix
+++ b/pkgs/desktops/cinnamon/nemo/default.nix
@@ -38,8 +38,6 @@ stdenv.mkDerivation rec {
     ./0002-patch-remove-update-mime-db-script.patch
   ];
 
-  NIX_CFLAGS_COMPILE = [ "-I${glib.dev}/include/gio-unix-2.0" ]; # TODO: https://github.com/NixOS/nixpkgs/issues/36468
-
   buildInputs = [
     glib
     gtk3
@@ -61,6 +59,11 @@ stdenv.mkDerivation rec {
     intltool
   ];
 
+  mesonFlags = [
+    # TODO: https://github.com/NixOS/nixpkgs/issues/36468
+    "-Dc_args=-I${glib.dev}/include/gio-unix-2.0"
+  ];
+
   meta = with stdenv.lib; {
     homepage = "https://github.com/linuxmint/nemo";
     description = "File browser for Cinnamon";
```

> It's so everywhere now that we've just gone with that.

@worldofpeace Understood.

I think `-Dc_args` is better and we should switch to it because

* that way all parts of meson can see the flag, passing it to potentially more places than we do with our low-level hack
* the flag shows up in the build logs, making it clear what's happening
