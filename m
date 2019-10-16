From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.phik: init at 0.9.8
Date: Wed, 16 Oct 2019 23:21:38 +0000
Message-ID: <71248.rc335751668@nixpkgs.nixlore.dev>
In-Reply-To: <71248.rc335744303@nixpkgs.nixlore.dev>
References: <71248@nixpkgs.nixlore.dev> <71248.rc335744303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71248#discussion_r335751668
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/phik/default.nix b/pkgs/development/python-modules/phik/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  '';
> +
> +  phases = [ "unpackPhase" "installPhase" ];
> +
> +  meta = with lib; {
> +    description = "Phi_K is a new and practical correlation coefficient based on several refinements to Pearson’s hypothesis test of independence of two variables.";
> +    homepage = https://phik.readthedocs.io/en/latest/;
> +    maintainers = with lib.maintainers; [ melsigl ];

Or `license = licenses.asl20` because of the `with lib;` above.
