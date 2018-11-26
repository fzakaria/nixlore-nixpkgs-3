From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] Rust cross compilation
Date: Mon, 26 Nov 2018 06:14:15 +0000
Message-ID: <50866.rc236131998@nixpkgs.nixlore.dev>
In-Reply-To: <50866.rc235238605@nixpkgs.nixlore.dev>
References: <50866@nixpkgs.nixlore.dev> <50866.rc235238605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50866#discussion_r236131998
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

Very weird! Is this doc incorrect:

https://cmake.org/cmake/help/latest/variable/CMAKE_HOST_SYSTEM_PROCESSOR.html#variable:CMAKE_HOST_SYSTEM_PROCESSOR

? At least cmake should use uname -m in this case.
