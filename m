From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] interception-tools: init at 0.1.1
Date: Thu, 31 Aug 2017 02:01:49 +0000
Message-ID: <28726.rc136231365@nixpkgs.nixlore.dev>
In-Reply-To: <28726.rc136013895@nixpkgs.nixlore.dev>
References: <28726@nixpkgs.nixlore.dev> <28726.rc136013895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28726#discussion_r136231365
X-GitHub-Login: vyp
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

I'm assuming you meant `libyamlcpp` because `libyaml` is for C, so it can't use boost anyway since boost is a c++ library.

But yeah so `libyamlcpp` is just a dependency for `interception-tools`, and `boost` is a dependency for the latest release of `libyamlcpp`. So `interception-tools` doesn't directly need boost at all, if that makes sense. However, the boost problem obviously disappears if I use a more recent *git* version of libyamlcpp instead, because they got rid of the boost dependency since their last release. So I thought that I should just do that. (And also, the latest release of libyamlcpp was in January 2016 too, so it's been a while.)

I guess, are you saying that `libyamlcppWithoutBoost` is a misleading name? In that case, maybe `libyamlcppGit` then? Or any suggestions? I don't know if there is a convention here.
