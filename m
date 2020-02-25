From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smartdns: init at 30
Date: Tue, 25 Feb 2020 10:59:45 +0000
Message-ID: <80931.rc383807912@nixpkgs.nixlore.dev>
In-Reply-To: <80931.rc383801917@nixpkgs.nixlore.dev>
References: <80931@nixpkgs.nixlore.dev> <80931.rc383801917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80931#discussion_r383807912
X-GitHub-Login: jtojnar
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

It is better to use as much upstream configs as possible to reduce the maintenance effort – the upstream service file will always have up-to-date recommended settings while our modules are prone to getting out of sync.

It would be even better if upstream used a regular build tool like Meson, Autotools or CMake that would install all the files to their appropriate locations and patch the paths in the service file according to the chosen `--prefix` so we did not even have to maintain our own `installPhase`.
