From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] pythonPackages.apache-airflow: init at 1.10.3
Date: Fri, 19 Jul 2019 21:24:33 +0000
Message-ID: <65026.rc305529272@nixpkgs.nixlore.dev>
In-Reply-To: <65026.patch.2d35ce16f4c5@nixpkgs.nixlore.dev>
References: <65026@nixpkgs.nixlore.dev> <65026.patch.2d35ce16f4c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65026#discussion_r305529272
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-appbuilder/default.nix b/pkgs/development/python-modules/flask-appbuilder/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +     --replace "Flask-JWT-Extended>=3.18,<4" "Flask-JWT-Extended"
> +  '';
> +
> +  checkPhase = ''
> +    # remove mockldap requirement
> +    rm flask_appbuilder/tests/_test_ldapsearch.py
> +    nosetests flask_appbuilder.api flask_appbuilder.tests.test_api
> +  '';

Is it worth leaving these in when they don't actually solve the problem?
