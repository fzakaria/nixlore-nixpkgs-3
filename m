From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.apache-airflow init 1.10.5
Date: Sat, 09 Nov 2019 00:06:05 +0000
Message-ID: <73074.rc344411629@nixpkgs.nixlore.dev>
In-Reply-To: <73074.patch.7af3a955c968@nixpkgs.nixlore.dev>
References: <73074@nixpkgs.nixlore.dev> <73074.patch.7af3a955c968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73074#discussion_r344411629
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-appbuilder/default.nix b/pkgs/development/python-modules/flask-appbuilder/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +     --replace "PyJWT>=1.7.1" "PyJWT" \
> +     --replace "Flask-SQLAlchemy>=2.4,<3" "Flask-SQLAlchemy" \
> +     --replace "Flask-JWT-Extended>=3.18,<4" "Flask-JWT-Extended"
> +  '';
> +
> +  checkPhase = ''
> +    # remove mockldap requirement
> +    rm flask_appbuilder/tests/_test_ldapsearch.py

instead of removing these files, can you pass them via `-I` to `nosetests`?
