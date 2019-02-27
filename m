From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] init pythonPackages.firetv for home-assistant
Date: Wed, 27 Feb 2019 16:49:29 +0000
Message-ID: <56324.rc260841977@nixpkgs.nixlore.dev>
In-Reply-To: <56324.rc260742899@nixpkgs.nixlore.dev>
References: <56324@nixpkgs.nixlore.dev> <56324.rc260742899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56324#discussion_r260841977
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

ah, actually m2crypto for `python3.6` fails on the stable branch (the one i tested): http://paste.krebsco.de/4Fq4VkC2/+inline
when i try to build on the current unstable channel i get another error, this time however for the package itself: http://paste.krebsco.de/pG6NNqtH/+inline `AttributeError: type object 'Callable' has no attribute '_abc_registry'` - the error persists even when i use the github sources
