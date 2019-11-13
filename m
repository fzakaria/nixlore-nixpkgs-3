From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.apache-airflow init 1.10.5
Date: Wed, 13 Nov 2019 21:08:29 +0000
Message-ID: <73074.rc346002187@nixpkgs.nixlore.dev>
In-Reply-To: <73074.patch.7af3a955c968@nixpkgs.nixlore.dev>
References: <73074@nixpkgs.nixlore.dev> <73074.patch.7af3a955c968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73074#discussion_r346002187
X-GitHub-Login: jonringer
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

you can do `nosetests -I=file_that_needs_networking` to ignore specific files, would still like to see at least a few tests to ensure teh package is roughly usable.
