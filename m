From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] cut-the-crap: init at 1.0.0
Date: Sun, 23 Feb 2020 17:52:27 +0000
Message-ID: <75794.rc383024623@nixpkgs.nixlore.dev>
In-Reply-To: <75794@nixpkgs.nixlore.dev>
References: <75794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75794#discussion_r383024623
X-GitHub-Login: doronbehar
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

Why is there no `meta` as with any regular derivation? Maybe I'm just not familiar with the Haskell ecosystem...
