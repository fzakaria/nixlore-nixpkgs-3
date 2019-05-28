From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl: get perl in HOST_PATH for patch-shebangs
Date: Tue, 28 May 2019 18:20:48 +0000
Message-ID: <61631.rc288239626@nixpkgs.nixlore.dev>
In-Reply-To: <61631.patch.764c298111a1@nixpkgs.nixlore.dev>
References: <61631@nixpkgs.nixlore.dev> <61631.patch.764c298111a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61631#discussion_r288239626
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/perl-modules/generic/default.nix b/pkgs/development/perl-modules/generic/default.nix
> @@ -36,6 +36,7 @@ toPerlModule(stdenv.mkDerivation (
>    {
>      name = "perl${perl.version}-${name}";
>      builder = ./builder.sh;
> +    buildInputs = buildInputs ++ [ perl ];
>      nativeBuildInputs = nativeBuildInputs ++ [ (perl.dev or perl) ];

With strictDeps only the nativeBuildInputs one is in path
