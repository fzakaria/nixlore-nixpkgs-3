From: "BrockoliniMorgan" <BrockoliniMorgan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.slycot: init at 0.7.1
Date: Tue, 11 Aug 2026 02:03:50 +0000
Message-ID: <421765.rc3754765847@nixpkgs.nixlore.dev>
In-Reply-To: <421765.patch.164815bda4e0@nixpkgs.nixlore.dev>
References: <421765@nixpkgs.nixlore.dev> <421765.patch.164815bda4e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421765#discussion_r3754765847
X-GitHub-Login: BrockoliniMorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260811020350.M4QwxvfAZNYGMeANYCYjrwMYqJDIsjyt3pUoLVvcedM@z>

> diff --git a/pkgs/development/python-modules/slycot/default.nix b/pkgs/development/python-modules/slycot/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "python-control";
> +    repo = "slycot";
> +    tag = "v${version}";
> +    hash = "sha256-be0PnlIprJlW1y1KGuY5rjLiSyzkyzQvl6ULPGjtRhU=";
> +  };
> +
> +  slicotReference = fetchFromGitHub {

Instead of fetching submodules individually, it's usually preferable to use `fetchSubmodules = true` in the src's `fetchFromGitHub` arguments. Note that the src's hash will also need to be regenerated
