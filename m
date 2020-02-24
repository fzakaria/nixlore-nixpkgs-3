From: "jappeace" <jappeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] cut-the-crap: init at 1.0.0
Date: Mon, 24 Feb 2020 16:02:41 +0000
Message-ID: <75794.rc383354925@nixpkgs.nixlore.dev>
In-Reply-To: <75794.rc383024623@nixpkgs.nixlore.dev>
References: <75794@nixpkgs.nixlore.dev> <75794.rc383024623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75794#discussion_r383354925
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/cut-the-crap/default.nix b/pkgs/applications/video/cut-the-crap/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  ];
> +  testHaskellDepends = [
> +    base exceptions generic-lens hspec hspec-core lens
> +    optparse-applicative optparse-generic regex-tdfa shelly
> +    system-filepath temporary text unliftio-core
> +  ];
> +  prePatch = "hpack";
> +  license = stdenv.lib.licenses.mit;

This is generated, but at the moment I'm waiting for haskellPackages to be updated so I can just do cdepillabout's suggestion.
