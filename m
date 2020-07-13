From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcstar: init at 1.7.2 + perl package dependencies
Date: Mon, 13 Jul 2020 14:09:53 +0000
Message-ID: <83021.rc453677662@nixpkgs.nixlore.dev>
In-Reply-To: <83021.patch.e672a6511276@nixpkgs.nixlore.dev>
References: <83021@nixpkgs.nixlore.dev> <83021.patch.e672a6511276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83021#discussion_r453677662
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gcstar/default.nix b/pkgs/applications/misc/gcstar/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    perlPackages.LWPProtocolHttps
> +    perlPackages.MP3Info
> +    perlPackages.MP3Tag
> +    perlPackages.NetFreeDB
> +    perlPackages.OggVorbisHeaderPurePerl
> +    perlPackages.Pango
> +    perlPackages.XMLSimple
> +    perlPackages.XMLParser ];

Could you move this out of the `mkDerivation` using a `let` expression? (Assuming this is only here to deduplicate `{,propagated}BuildInputs`.
