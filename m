From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aview: new at 1.3.0rc1-debian4
Date: Sun, 23 Feb 2020 17:42:34 +0000
Message-ID: <77711.rc383023957@nixpkgs.nixlore.dev>
In-Reply-To: <77711.patch.9aec1c70507b@nixpkgs.nixlore.dev>
References: <77711@nixpkgs.nixlore.dev> <77711.patch.9aec1c70507b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77711#discussion_r383023957
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/aview/default.nix b/pkgs/applications/graphics/aview/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, stdenv, fetchFromGitHub, aalib, ncurses }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "aview";
> +  version = "1.3.0rc1-debian4";
> +
> +  src = fetchFromGitHub {

Why do you choose your _own_ fork for this? Upstream seems to point to sourceforge for source code download. If you'd like to advertise your own fork in NixOS, that's totally legit. Just name the package a little bit differently (maybe `aview-deepfire`) and change the homepage URL.

If your own fork in comparison with upstream is just a matter of a few bug fixes, it'd be a bit more pragmatic perhaps to use `patches` instead of a completely different fork.
