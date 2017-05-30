From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.flask_migrate: 1.7.0 -> 2.0.3
Date: Tue, 30 May 2017 11:34:03 +0000
Message-ID: <26233.rc119074516@nixpkgs.nixlore.dev>
In-Reply-To: <26233.rc119074110@nixpkgs.nixlore.dev>
References: <26233@nixpkgs.nixlore.dev> <26233.rc119074110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26233#discussion_r119074516
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-migrate/default.nix b/pkgs/development/python-modules/flask-migrate/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    inherit pname version;
> +    sha256 = "107x78lkqsnbg92dld3dkagg07jvchp3ib3y0sivc4ipz6n1y7rk";
> +  };
> +
> +  # When tests run with python3*, tests should run commands as "python3 <args>",
> +  # not "python <args>"
> +  patchPhase = ''
> +    substituteInPlace tests/test_migrate.py --replace "python" "${python.executable}"

This wasn't added by me. I'll try removing it.
