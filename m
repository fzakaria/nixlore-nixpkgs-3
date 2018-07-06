From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Introduce "wrapCommand" builder
Date: Fri, 06 Jul 2018 23:29:57 +0000
Message-ID: <43074.rc200792022@nixpkgs.nixlore.dev>
In-Reply-To: <43074.rc200546360@nixpkgs.nixlore.dev>
References: <43074@nixpkgs.nixlore.dev> <43074.rc200546360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43074#discussion_r200792022
X-GitHub-Login: orivej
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

> `#!/usr/bin/env perl` will work everywhere!

There is no `/usr/bin/env` in Nix sandbox. (I have not read the context of this PR so I don't know if this is important or not.)
