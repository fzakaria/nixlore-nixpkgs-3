From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos-option C++ rewrite with --all
Date: Fri, 06 Sep 2019 17:43:34 +0000
Message-ID: <68193.rc321841108@nixpkgs.nixlore.dev>
In-Reply-To: <68193.rc321833139@nixpkgs.nixlore.dev>
References: <68193@nixpkgs.nixlore.dev> <68193.rc321833139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68193#discussion_r321841108
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-option/default.nix b/nixos/modules/installer/tools/nixos-option/default.nix
> @@ -0,0 +1,7 @@
> +{stdenv, boost, cmake, pkgconfig, nix, ... }:
> +stdenv.mkDerivation rec {
> +  name = "nixos-option";
> +  src = ./.;
> +  nativeBuildInputs = [ cmake pkgconfig ];
> +  buildInputs = [ boost nix ];
> +}

License added.

Unpacking and copying from nix sources: That would probably be more more trouble than it's worth -- more code to do that than is copied over.  It's not critical that it be kept in perfect sync with nix -- these are convenience utility-style functions, not things that depend upon nix implementation details in a brittle way.  I plan to propose to the nix maintainers making these utility functions part of nix's exported API, but I wanted to move forward with this in parallel.  Ideally, this copied-from-nix code will go away soon.

Thanks!
