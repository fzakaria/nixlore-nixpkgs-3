From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] interception-tools: init at 0.1.1
Date: Wed, 30 Aug 2017 09:11:37 +0000
Message-ID: <28726.rc136013895@nixpkgs.nixlore.dev>
In-Reply-To: <28726.patch.e0b44a09b84e@nixpkgs.nixlore.dev>
References: <28726@nixpkgs.nixlore.dev> <28726.patch.e0b44a09b84e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28726#discussion_r136013895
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

This means, it also needs `libyaml` without boost and not just a newer version?
