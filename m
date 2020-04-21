From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pulsectl: init at 20.4.3
Date: Tue, 21 Apr 2020 10:56:01 +0000
Message-ID: <85565.rc412082810@nixpkgs.nixlore.dev>
In-Reply-To: <85565.rc411884045@nixpkgs.nixlore.dev>
References: <85565@nixpkgs.nixlore.dev> <85565.rc411884045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85565#discussion_r412082810
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pulsectl/default.nix b/pkgs/development/python-modules/pulsectl/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +      libpulse = "${libpulseaudio.out}/lib/libpulse${stdenv.hostPlatform.extensions.sharedLibrary}";
> +      librt = "${glibc.out}/lib/librt${stdenv.hostPlatform.extensions.sharedLibrary}";
> +    })
> +  ];
> +
> +  checkInputs = [ pulseaudio ];
> +  checkPhase = ''
> +    python -m unittest pulsectl.tests.all

Done
