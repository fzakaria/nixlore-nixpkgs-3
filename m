From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk24x: fix build with gcc6
Date: Mon, 28 Aug 2017 11:46:52 +0000
Message-ID: <28633.rc135504134@nixpkgs.nixlore.dev>
In-Reply-To: <28633.rc135501136@nixpkgs.nixlore.dev>
References: <28633@nixpkgs.nixlore.dev> <28633.rc135501136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28633#discussion_r135504134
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

Always for patches. In some case like yours `fetchurl` might be fine. But that way it is more consistent.
