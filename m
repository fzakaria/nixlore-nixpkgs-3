From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diceware: 0.9.3 -> 0.9.4
Date: Wed, 28 Feb 2018 11:56:15 +0000
Message-ID: <36114.rc171221830@nixpkgs.nixlore.dev>
In-Reply-To: <36114.rc171214723@nixpkgs.nixlore.dev>
References: <36114@nixpkgs.nixlore.dev> <36114.rc171214723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36114#discussion_r171221830
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/diceware/default.nix b/pkgs/tools/security/diceware/default.nix
> @@ -7,28 +7,14 @@ with pythonPackages;
> [...]
> -      sha256 = "0nxvxiqvxfsa9y6zwy9k7shsd0fk92psdzi4klqwd4wy3lbmw8di";
> -    })
> -    (fetchpatch {
> -      url = "${meta.homepage}/commit/a7d844df76cd4b95a717f21ef5aa6167477b6733.patch";
> -      sha256 = "0ab4fc2pbl2hcxqw5rr6awbhlnmdna6igqjijywwr1byzb7ga4iq";
> -    })
> -  ];
> +  nativeBuildInputs = [ coverage pytest pytestrunner ];

Yeah, it provides `setup.py pytest`.
@asymmetric I'd say just put `pytestrunner` it in `nativeBuildInputs` as it is done that way for other packages as well. We can change it later for all packages using `pytestrunner` at once.
