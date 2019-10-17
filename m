From: "acairncross" <acairncross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.phik: init at 0.9.8
Date: Thu, 17 Oct 2019 11:40:35 +0000
Message-ID: <71248.rc335954873@nixpkgs.nixlore.dev>
In-Reply-To: <71248.patch.e22d5c10edab@nixpkgs.nixlore.dev>
References: <71248@nixpkgs.nixlore.dev> <71248.patch.e22d5c10edab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71248#discussion_r335954873
X-GitHub-Login: acairncross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/phik/default.nix b/pkgs/development/python-modules/phik/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    mkdir -p dist
> +    cp "$src" "dist/$(stripHash "$src")"
> +  '';
> +
> +  phases = [ "unpackPhase" "installPhase" ];
> +
> +  meta = with lib; {
> +    description = "Phi_K is a new and practical correlation coefficient based on several refinements to Pearson’s hypothesis test of independence of two variables.";

This is quite a long description so should probably be the `longDescription`, and the `description` can just be "Phi_K correlation analyzer library"
