From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] interception-tools: init at 0.1.1
Date: Thu, 31 Aug 2017 18:05:47 +0000
Message-ID: <28726.rc136407315@nixpkgs.nixlore.dev>
In-Reply-To: <28726.rc136013895@nixpkgs.nixlore.dev>
References: <28726@nixpkgs.nixlore.dev> <28726.rc136013895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28726#discussion_r136407315
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/interception-tools/default.nix b/pkgs/tools/inputmethods/interception-tools/default.nix
> @@ -0,0 +1,49 @@
> +{ stdenv, fetchurl, fetchFromGitHub, pkgconfig, cmake, libyamlcpp, libevdev,
> +  libudev }:
> +
> +let
> +  libyamlcppWithoutBoost = libyamlcpp.overrideAttrs (oldAttrs: rec {

I would move this expression next to `libyamlcpp` in `all-packages.nix`, with a comment that it is required by `interception-tools`. This way we can easier remove it again when there is a `libyamlcpp` update.
