From: "LEXUGE" <LEXUGE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smartdns: init at 30
Date: Tue, 25 Feb 2020 11:02:18 +0000
Message-ID: <80931.rc383809181@nixpkgs.nixlore.dev>
In-Reply-To: <80931.rc383801917@nixpkgs.nixlore.dev>
References: <80931@nixpkgs.nixlore.dev> <80931.rc383801917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80931#discussion_r383809181
X-GitHub-Login: LEXUGE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/smartdns/default.nix b/pkgs/tools/networking/smartdns/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    sha256 = "06kgmahgma0ybhacqzj5sfazmhzs3p27a0sxik4xbbk3dyqn9ykj";
> +  };
> +
> +  buildInputs = [ openssl ];
> +
> +  sourceRoot = "source/src";
> +
> +  installPhase = "install -Dm755 smartdns $out/bin/smartdns";

> It is better to use as much upstream configs as possible to reduce the maintenance effort (the upstream service file will always have the recommended settings).
> 
> It would be even better if upstream used a regular build tool like Meson, Autotools or CMake that would install all the files to their appropriate locations and patch the paths in the service file according to the chosen `--prefix` so we did not even have to maintain our own `installPhase`.

`installPhase` is required since upstream has not taken steps into such tools. I will try to use upstream service file instead but would you like to give me an example package? It will be gladly.
