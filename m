From: "illegalprime" <illegalprime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.TermReadKey: add workarounds for cross compilation
Date: Tue, 19 Feb 2019 15:23:18 +0000
Message-ID: <56019.rc258087989@nixpkgs.nixlore.dev>
In-Reply-To: <56019.patch.33ef2829b663@nixpkgs.nixlore.dev>
References: <56019@nixpkgs.nixlore.dev> <56019.patch.33ef2829b663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56019#discussion_r258087989
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/perl-modules/generic/default.nix b/pkgs/development/perl-modules/generic/default.nix
> @@ -37,6 +37,6 @@ stdenv.mkDerivation (
>      name = "perl${perl.version}-${name}";
>      builder = ./builder.sh;
>      nativeBuildInputs = nativeBuildInputs ++ [ (perl.dev or perl) ];
> -    inherit perl;
> +    perl = buildPackages.perl;

it's used at the end of this line https://github.com/NixOS/nixpkgs/blob/33ef2829b663945d0d7ae702a6f5f5f342760401/pkgs/development/perl-modules/generic/builder.sh#L25 to give perl's Makefile a version of perl that can be used on the build platform (during build time).
