From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ili2c: init at 5.0.0
Date: Sun, 14 Jul 2019 14:18:14 +0000
Message-ID: <56893.rc303246143@nixpkgs.nixlore.dev>
In-Reply-To: <56893.rc303222522@nixpkgs.nixlore.dev>
References: <56893@nixpkgs.nixlore.dev> <56893.rc303222522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56893#discussion_r303246143
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ili2c/default.nix b/pkgs/tools/misc/ili2c/default.nix
> @@ -0,0 +1,38 @@
> +{ stdenv, fetchFromGitHub, jdk, ant, makeWrapper, jre }:
> +
> +stdenv.mkDerivation rec {
> +  name = "ili2c-${version}";
> +  version = "4.7.11";
> +
> +  buildInputs = [ ant jdk makeWrapper ];

Probably. :thinking:
`nativeBuildInputs` is for buildtime-only dependencies (not needed at runtime), isn't it? (And `buildInputs` for dependencies needed at both, build-time and runtime?)

And `jdk` and `makeWrapper` should probably be buildtime-only, too, shouldn't they ? (I think only `jre` should be a runtime dependency, in this case. And as that should be implicit due to the wrapper script's closure, I probably won't even have to specify it as such?)

Though https://nixos.org/nixpkgs/manual/#sec-language-java currently suggests `buildInputs` for `jdk`, `ant` and `makeWrapper`. Should the manual be revised in that regard?
