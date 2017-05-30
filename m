From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.flask_migrate: 1.7.0 -> 2.0.3
Date: Tue, 30 May 2017 11:31:25 +0000
Message-ID: <26233.rc119073999@nixpkgs.nixlore.dev>
In-Reply-To: <26233.patch.a1c15989aa83@nixpkgs.nixlore.dev>
References: <26233@nixpkgs.nixlore.dev> <26233.patch.a1c15989aa83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26233#discussion_r119073999
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-migrate/default.nix b/pkgs/development/python-modules/flask-migrate/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "107x78lkqsnbg92dld3dkagg07jvchp3ib3y0sivc4ipz6n1y7rk";
> +  };
> +
> +  # When tests run with python3*, tests should run commands as "python3 <args>",
> +  # not "python <args>"
> +  patchPhase = ''

postPatch, try not to override the default phases when its not needed
