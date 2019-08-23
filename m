From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dbus: don't make datadir /etc, set runstatedir to /run
Date: Fri, 23 Aug 2019 21:59:11 +0000
Message-ID: <67363.rc317315157@nixpkgs.nixlore.dev>
In-Reply-To: <67363.rc317266145@nixpkgs.nixlore.dev>
References: <67363@nixpkgs.nixlore.dev> <67363.rc317266145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67363#discussion_r317315157
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dbus/default.nix b/pkgs/development/libraries/dbus/default.nix
> @@ -1,92 +1,115 @@
> [...]
> -                  && libSM != null;
> +  && libICE != null
> +  && libSM != null
> +;
>  
>  let
> +
> +dbus = stdenv.mkDerivation rec {

```patch
diff --git a/pkgs/development/libraries/dbus/default.nix b/pkgs/development/libraries/dbus/default.nix
index 34f1a9c3af5..c962f50d3b8 100644
--- a/pkgs/development/libraries/dbus/default.nix
+++ b/pkgs/development/libraries/dbus/default.nix
@@ -15,9 +15,7 @@ assert
   x11Support ->
     libX11 != null && libICE != null && libSM != null;
 
-let
-
-dbus = stdenv.mkDerivation rec {
+stdenv.mkDerivation rec {
   pname = "dbus";
   version = "1.12.16";
 
@@ -109,6 +107,4 @@ dbus = stdenv.mkDerivation rec {
     license = licenses.gpl2Plus; # most is also under AFL-2.1
     platforms = platforms.unix;
   };
-};
-
-in dbus
+}

```
