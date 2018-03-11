From: "jfrankenau" <jfrankenau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add sundials
Date: Sun, 11 Mar 2018 15:45:26 +0000
Message-ID: <36526.rc173659205@nixpkgs.nixlore.dev>
In-Reply-To: <36526.patch.46f9e1063618@nixpkgs.nixlore.dev>
References: <36526@nixpkgs.nixlore.dev> <36526.patch.46f9e1063618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36526#discussion_r173659205
X-GitHub-Login: jfrankenau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sundials/default.nix b/pkgs/development/libraries/sundials/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  buildInputs = [ cmake python ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Suite of nonlinear differential/algebraic equation solvers";
> +    homepage    = https://computation.llnl.gov/casc/sundials/main.html;
> +    platforms   = platforms.all;
> +    maintainers = [ idontgetoutmuch ];
> +    licencse    = { url = https://computation.llnl.gov/projects/sundials/license; };

Typo here: `licencse` -> `license`. Also that looks like a three-clause BSD license and thus can be referenced by `licenses.bsd3`.
