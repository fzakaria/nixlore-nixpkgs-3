From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.phik: init at 0.9.8
Date: Wed, 16 Oct 2019 23:20:59 +0000
Message-ID: <71248.rc335751525@nixpkgs.nixlore.dev>
In-Reply-To: <71248.rc335744172@nixpkgs.nixlore.dev>
References: <71248@nixpkgs.nixlore.dev> <71248.rc335744172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71248#discussion_r335751525
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/phik/default.nix b/pkgs/development/python-modules/phik/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  unpackPhase = ''
> +    mkdir -p dist
> +    cp "$src" "dist/$(stripHash "$src")"
> +  '';
> +
> +  phases = [ "unpackPhase" "installPhase" ];
> +
> +  meta = with lib; {

Better change `with lib.maintainers` to `with maintainers;`
