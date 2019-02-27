From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] init pythonPackages.firetv for home-assistant
Date: Wed, 27 Feb 2019 16:57:22 +0000
Message-ID: <56324.rc260845732@nixpkgs.nixlore.dev>
In-Reply-To: <56324.rc260742899@nixpkgs.nixlore.dev>
References: <56324@nixpkgs.nixlore.dev> <56324.rc260742899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56324#discussion_r260845732
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/adb-homeassistant/default.nix b/pkgs/development/python-modules/adb-homeassistant/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    rsa
> +    pycryptodome
> +  ];
> +
> +
> +  checkInputs = [ m2crypto ];
> +  # disabled as the only test implemented requires m2crypto, resulting in
> +  #   undefined symbol: PyFile_Check

I've changed the package to load the github sources and essentially run the travis-ci commands. That means tests are now enabled and working
