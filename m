From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.apache-airflow init 1.10.5
Date: Sat, 09 Nov 2019 00:06:58 +0000
Message-ID: <73074.rc344411761@nixpkgs.nixlore.dev>
In-Reply-To: <73074.patch.7af3a955c968@nixpkgs.nixlore.dev>
References: <73074@nixpkgs.nixlore.dev> <73074.patch.7af3a955c968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73074#discussion_r344411761
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-appbuilder/default.nix b/pkgs/development/python-modules/flask-appbuilder/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +  checkPhase = ''
> +    # remove mockldap requirement
> +    rm flask_appbuilder/tests/_test_ldapsearch.py
> +    nosetests flask_appbuilder.api flask_appbuilder.tests.test_api
> +  '';
> +
> +  # majority of tests require network access or mongo
> +  doCheck = false;

so there's more tests that would need to be disabled? In that case, it might make sense to remove `checkPhase` entirely…
