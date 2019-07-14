From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ili2c: init at 5.0.0
Date: Sun, 14 Jul 2019 13:51:57 +0000
Message-ID: <56893.rc303244843@nixpkgs.nixlore.dev>
In-Reply-To: <56893.rc303222493@nixpkgs.nixlore.dev>
References: <56893@nixpkgs.nixlore.dev> <56893.rc303222493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56893#discussion_r303244843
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

Will I then have to build the `rev` string (which interestingly follows the `"${pname}-${version}"` pattern) explicitly instead?
