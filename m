From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Introduce "wrapCommand" builder
Date: Fri, 06 Jul 2018 22:14:12 +0000
Message-ID: <43074.rc200782759@nixpkgs.nixlore.dev>
In-Reply-To: <43074.rc200546360@nixpkgs.nixlore.dev>
References: <43074@nixpkgs.nixlore.dev> <43074.rc200546360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43074#discussion_r200782759
X-GitHub-Login: matthewbauer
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

Yeah it may be wanted it some cases. In this case perl is used as the interpreter so the shebang is kind of unused. What's nice about this is it means we can reuse the original path of the file - so fixed output can keep their paths.

For this one anyway it has the correct shebang (```#!/usr/bin/env perl``` will work everywhere!) So it seemed reasonable to avoid the patchShebangs.

The problem with patchShebangs is that it doesn't differentiate between "nativeBuildInputs" & "buildInputs" - so you can wind up with references from nativeBuildInputs in your output paths if you're not careful. It needs to be reworked to be compatible with cross compilation & strictDeps.
