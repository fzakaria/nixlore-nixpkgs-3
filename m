From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] Refactor libprefixed packages to multioutput
Date: Tue, 01 May 2018 21:31:08 +0000
Message-ID: <38494.rc185340012@nixpkgs.nixlore.dev>
In-Reply-To: <38494.rc185242363@nixpkgs.nixlore.dev>
References: <38494@nixpkgs.nixlore.dev> <38494.rc185242363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38494#discussion_r185340012
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/jackaudio/default.nix b/pkgs/misc/jackaudio/default.nix
> @@ -17,12 +16,10 @@ let
> [...]
>  
> -  libOnly = prefix == "lib";
> -
>    optDbus = if stdenv.isDarwin then null else shouldUsePkg dbus;
> -  optPythonDBus = if libOnly then null else shouldUsePkg dbus-python;
> -  optLibffado = if libOnly then null else shouldUsePkg libffado;
> -  optAlsaLib = if libOnly then null else shouldUsePkg alsaLib;
> +  optPythonDBus = shouldUsePkg dbus-python;

It don't used outside of mixer, so if we move mixer to own app, we can drop dbus-python in main ffado.
