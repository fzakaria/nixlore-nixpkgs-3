From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk24x: fix build with gcc6
Date: Mon, 28 Aug 2017 11:29:17 +0000
Message-ID: <28633.rc135501136@nixpkgs.nixlore.dev>
In-Reply-To: <28633.patch.22a270b05037@nixpkgs.nixlore.dev>
References: <28633@nixpkgs.nixlore.dev> <28633.patch.22a270b05037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28633#discussion_r135501136
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webkitgtk/2.4.nix b/pkgs/development/libraries/webkitgtk/2.4.nix
> @@ -44,6 +44,10 @@ stdenv.mkDerivation rec {
>    '';
>    patches = [
>      ./webcore-svg-libxml-cflags.patch
> +    (fetchurl {

please also use `fetchpatch` here
