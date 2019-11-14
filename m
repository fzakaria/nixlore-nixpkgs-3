From: "ingenieroariel" <ingenieroariel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.apache-airflow init 1.10.5
Date: Thu, 14 Nov 2019 17:33:26 +0000
Message-ID: <73074.rc346449550@nixpkgs.nixlore.dev>
In-Reply-To: <73074.rc346002187@nixpkgs.nixlore.dev>
References: <73074@nixpkgs.nixlore.dev> <73074.rc346002187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73074#discussion_r346449550
X-GitHub-Login: ingenieroariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-openid/default.nix b/pkgs/development/python-modules/python-openid/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  ];
> +
> +  checkPhase = ''
> +    nosetests
> +  '';
> +
> +  # most tests require network access
> +  doCheck = false;

This module was completely removed as it was just adding python2Packages.python-openid which is not needed for this python3Packages.apache-airflow.
