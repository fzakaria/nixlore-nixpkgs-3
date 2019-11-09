From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.apache-airflow init 1.10.5
Date: Sat, 09 Nov 2019 00:05:40 +0000
Message-ID: <73074.rc344411558@nixpkgs.nixlore.dev>
In-Reply-To: <73074.patch.7af3a955c968@nixpkgs.nixlore.dev>
References: <73074@nixpkgs.nixlore.dev> <73074.patch.7af3a955c968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73074#discussion_r344411558
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-admin/default.nix b/pkgs/development/python-modules/flask-admin/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +  checkPhase = ''
> +    # disable tests that require mongodb, postresql
> +    rm flask_admin/tests/mongoengine/test_basic.py
> +    rm flask_admin/tests/pymongo/__init__.py
> +    rm flask_admin/tests/test_form_upload.py
> +    rm flask_admin/tests/sqla/test_postgres.py
> +    rm flask_admin/tests/geoa/test_basic.py

instead of removing these files, can you pass them via `-I` to `nosetests`?
