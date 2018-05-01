From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] Refactor libprefixed packages to multioutput
Date: Tue, 01 May 2018 15:01:38 +0000
Message-ID: <38494.rc185242363@nixpkgs.nixlore.dev>
In-Reply-To: <38494.patch.1596d7f3f6b0@nixpkgs.nixlore.dev>
References: <38494@nixpkgs.nixlore.dev> <38494.patch.1596d7f3f6b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38494#discussion_r185242363
X-GitHub-Login: matthewbauer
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

You can probably get rid of shouldUsePkg. I think they are officially deprecated (just use dbus-python directly).
