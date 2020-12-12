From: "dmrauh" <dmrauh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.wsnsimpy: init at 0.2.5
Date: Sat, 12 Dec 2020 15:36:45 +0000
Message-ID: <75378.rc541624205@nixpkgs.nixlore.dev>
In-Reply-To: <75378.rc536310467@nixpkgs.nixlore.dev>
References: <75378@nixpkgs.nixlore.dev> <75378.rc536310467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75378#discussion_r541624205
X-GitHub-Login: dmrauh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wsnsimpy/default.nix b/pkgs/development/python-modules/wsnsimpy/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  propagatedBuildInputs = [ setuptools simpy ]
> +    ++ lib.optional enableVisualization tkinter;
> +
> +  # No test cases are included, thus unittest tries to run the examples, which
> +  # fail because no DISPLAYs are available.
> +  doCheck = false;
> +

I added `wsnsimpy.wsnsimpy_tk` to `pythonImportsCheck` just like I did with the `propagatedBuildInputs`.
