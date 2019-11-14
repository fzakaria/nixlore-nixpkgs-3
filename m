From: "ingenieroariel" <ingenieroariel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.apache-airflow init 1.10.5
Date: Thu, 14 Nov 2019 20:18:40 +0000
Message-ID: <73074.rc346525982@nixpkgs.nixlore.dev>
In-Reply-To: <73074.rc345498596@nixpkgs.nixlore.dev>
References: <73074@nixpkgs.nixlore.dev> <73074.rc345498596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73074#discussion_r346525982
X-GitHub-Login: ingenieroariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-babelex/default.nix b/pkgs/development/python-modules/flask-babelex/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  checkInputs = [
> +    pytest
> +  ];
> +
> +  checkPhase = ''
> +    # Disabled 3 tests failing due to string representations of dates:
> +    # Like "12. April 2010 um 15:46:00 MESZ" != 12. "April 2010 15:46:00 MESZ"

I have not checked airflow I10n but I opened a PR on their repo to follow up: https://github.com/mrjoes/flask-babelex/issues/17
