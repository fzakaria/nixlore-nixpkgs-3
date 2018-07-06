From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Introduce "wrapCommand" builder
Date: Fri, 06 Jul 2018 04:23:19 +0000
Message-ID: <43074.rc200546360@nixpkgs.nixlore.dev>
In-Reply-To: <43074.patch.fe6f4beded8d@nixpkgs.nixlore.dev>
References: <43074@nixpkgs.nixlore.dev> <43074.patch.fe6f4beded8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43074#discussion_r200546360
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/nix-generate-from-cpan.nix b/maintainers/scripts/nix-generate-from-cpan.nix
> @@ -1,25 +1,16 @@
> [...]
> -
> -  phases = [ "installPhase" ];
> -
> -  installPhase =
> -    ''
> -      mkdir -p $out/bin
> -      cp ${./nix-generate-from-cpan.pl} $out/bin/nix-generate-from-cpan
> -      patchShebangs $out/bin/nix-generate-from-cpan

So now patchShebangs is no longer being done? Is that intentional? I'm thinking of the case where people want to run the wrapped program directly for any reason – maybe this should be part of makeCommand?
