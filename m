From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twolame: init at 2017-09-27
Date: Sat, 30 Sep 2017 13:46:15 +0000
Message-ID: <29914.rc142006510@nixpkgs.nixlore.dev>
In-Reply-To: <29914.rc142006454@nixpkgs.nixlore.dev>
References: <29914@nixpkgs.nixlore.dev> <29914.rc142006454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29914#discussion_r142006510
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/twolame/default.nix b/pkgs/development/libraries/twolame/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, fetchFromGitHub
> +, autoreconfHook, pkgconfig, libsndfile }:
> +
> +stdenv.mkDerivation rec {
> +
> +  name = "twolame-${version}";
> +  version = "git-2017-09-27";

But don't append unstable, since this is the only version and you treat it as stable.
