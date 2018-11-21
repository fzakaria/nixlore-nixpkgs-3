From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] Rust cross compilation
Date: Wed, 21 Nov 2018 02:49:42 +0000
Message-ID: <50866.rc235238605@nixpkgs.nixlore.dev>
In-Reply-To: <50866@nixpkgs.nixlore.dev>
References: <50866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50866#discussion_r235238605
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpfm/default.nix b/pkgs/development/libraries/libpfm/default.nix
> @@ -11,6 +11,11 @@ stdenv.mkDerivation rec {
>  
>    installFlags = "DESTDIR=\${out} PREFIX= LDCONFIG=true";
>  
> +  makeFlags = [
> +    "ARCH=${stdenv.targetPlatform.uname.processor}"

Just a note - libpfm looks to be using ```uname -m```. This is technically supposed to be ```uname -p```. Are those supposed to be identical?
